import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "npm:@supabase/supabase-js@2";

const PROVIDER_BASE = "https://use.api.co.id/idx/v2";
const PROVIDER_NAME = "Api.co.id IDX Market Data";
const SYMBOLS = ["BBCA", "BBRI", "BMRI", "TLKM"] as const;
const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type, x-merciva-sync-secret",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Content-Type": "application/json",
};

function json(body: unknown, status = 200) {
  return new Response(JSON.stringify(body), { status, headers: corsHeaders });
}
function numberOrNull(value: unknown): number | null {
  if (value === null || value === undefined || value === "") return null;
  const n = Number(value);
  return Number.isFinite(n) ? n : null;
}
function marketState(value: unknown): "open" | "closed" | "pre_market" | "after_hours" | "unknown" {
  const s = String(value ?? "").toLowerCase();
  if (s.includes("pre")) return "pre_market";
  if (s.includes("after")) return "after_hours";
  if (s.includes("open") || s.includes("regular") || s.includes("continuous")) return "open";
  if (s.includes("closed") || s.includes("break") || s.includes("close")) return "closed";
  return "unknown";
}
function dateIso(value: unknown): string | null {
  if (!value) return null;
  const d = new Date(String(value));
  return Number.isNaN(d.getTime()) ? null : d.toISOString();
}

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  if (req.method !== "POST") return json({ ok: false, error: "Use POST." }, 405);

  const expectedSecret = Deno.env.get("MERCIVA_SYNC_SECRET");
  const suppliedSecret = req.headers.get("x-merciva-sync-secret");
  if (!expectedSecret || !suppliedSecret || suppliedSecret !== expectedSecret) {
    return json({ ok: false, error: "Unauthorized. Configure the function secret and send the sync header." }, 401);
  }

  const providerKey = Deno.env.get("API_CO_ID_KEY");
  if (!providerKey) {
    return json({ ok: false, error: "API_CO_ID_KEY is not configured in Supabase Edge Function Secrets." }, 503);
  }

  const supabaseUrl = Deno.env.get("SUPABASE_URL");
  const secretKeysRaw = Deno.env.get("SUPABASE_SECRET_KEYS");
  let supabaseKey = "";
  if (secretKeysRaw) {
    try { supabaseKey = JSON.parse(secretKeysRaw).default ?? ""; } catch { /* use legacy fallback below */ }
  }
  supabaseKey = supabaseKey || Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") || "";
  if (!supabaseUrl || !supabaseKey) {
    return json({ ok: false, error: "Supabase server credentials are unavailable in the function environment." }, 503);
  }

  const admin = createClient(supabaseUrl, supabaseKey, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
  const now = new Date().toISOString();
  const successes: string[] = [];
  const errors: string[] = [];
  let anyLive = false;
  let anyQuote = false;

  for (const symbol of SYMBOLS) {
    try {
      const quoteRes = await fetch(`${PROVIDER_BASE}/chart/quote/${symbol}`, {
        headers: { "x-api-co-id": providerKey, "Accept": "application/json" },
      });
      if (!quoteRes.ok) throw new Error(`Quote HTTP ${quoteRes.status}`);
      const quoteBody = await quoteRes.json();
      if (quoteBody?.is_success !== true) throw new Error(String(quoteBody?.message ?? "Quote request unsuccessful"));

      const snapshot = quoteBody?.data?.data ?? {};
      const meta = quoteBody?.data?.meta ?? {};
      const state = marketState(snapshot.market_status);
      const last = numberOrNull(snapshot.last);
      const staleSeconds = numberOrNull(meta.stale_seconds);
      const dataStatus = last === null
        ? "unavailable"
        : state === "open" && (staleSeconds === null || staleSeconds <= 300)
          ? "live"
          : state === "open"
            ? "delayed"
            : "end_of_day";

      const quoteRow = {
        symbol,
        display_name: String(snapshot.name ?? symbol),
        asset_class: "equity",
        exchange_code: "IDX",
        currency: "IDR",
        price: last,
        change_value: numberOrNull(snapshot.change),
        change_percent: numberOrNull(snapshot.change_pct),
        market_state: state,
        data_status: dataStatus,
        source: PROVIDER_NAME,
        source_timestamp: dateIso(meta.as_of) ?? dateIso(snapshot.date),
        fetched_at: now,
        updated_at: now,
      };
      const { error: quoteError } = await admin.from("market_quotes").upsert(quoteRow, { onConflict: "symbol" });
      if (quoteError) throw new Error(`Database quote write: ${quoteError.message}`);
      anyQuote = true;
      if (dataStatus === "live") anyLive = true;

      // Daily history is deliberately limited to the most recent 60 calendar days
      // to keep the free trial quota under control.
      const from = new Date(Date.now() - 60 * 24 * 60 * 60 * 1000).toISOString().slice(0, 10);
      const to = new Date().toISOString().slice(0, 10);
      const dailyRes = await fetch(
        `${PROVIDER_BASE}/chart/daily/${symbol}?timeframe=1d&from=${from}&to=${to}&order=asc`,
        { headers: { "x-api-co-id": providerKey, "Accept": "application/json" } },
      );
      if (!dailyRes.ok) throw new Error(`Daily history HTTP ${dailyRes.status}`);
      const dailyBody = await dailyRes.json();
      if (dailyBody?.is_success !== true) throw new Error(String(dailyBody?.message ?? "Daily history unsuccessful"));
      const bars = Array.isArray(dailyBody?.data?.data) ? dailyBody.data.data : [];
      const candleRows = bars.flatMap((bar: Record<string, unknown>) => {
        const candleDate = String(bar.date ?? "");
        const open = numberOrNull(bar.open), high = numberOrNull(bar.high);
        const low = numberOrNull(bar.low), close = numberOrNull(bar.close);
        if (!candleDate || open === null || high === null || low === null || close === null) return [];
        return [{
          symbol, interval: "1d",
          candle_time: new Date(`${candleDate}T00:00:00+07:00`).toISOString(),
          open, high, low, close,
          volume: numberOrNull(bar.volume),
          source: PROVIDER_NAME,
        }];
      });
      if (candleRows.length) {
        const { error: candleError } = await admin.from("market_candles").upsert(candleRows, {
          onConflict: "symbol,interval,candle_time",
        });
        if (candleError) throw new Error(`Database candle write: ${candleError.message}`);
      }
      successes.push(symbol);
    } catch (error) {
      errors.push(`${symbol}: ${error instanceof Error ? error.message : String(error)}`);
    }
  }

  const feedStatus = anyQuote ? (anyLive ? "live" : "end_of_day") : "unavailable";
  const connectionStatus = anyQuote ? (errors.length ? "degraded" : "connected") : "disconnected";
  const { error: feedError } = await admin.from("market_feed_status").upsert({
    id: 1,
    provider: PROVIDER_NAME,
    connection_status: connectionStatus,
    data_status: feedStatus,
    last_success_at: anyQuote ? now : null,
    last_error: errors.length ? errors.join(" | ").slice(0, 1500) : null,
    updated_at: now,
  }, { onConflict: "id" });

  if (feedError) return json({ ok: false, successes, errors, feed_error: feedError.message }, 500);
  return json({
    ok: errors.length === 0 && successes.length > 0,
    provider: PROVIDER_NAME,
    symbols_requested: SYMBOLS,
    symbols_updated: successes,
    errors,
    requests_used_estimate: SYMBOLS.length * 2,
    data_status: feedStatus,
    connection_status: connectionStatus,
    fetched_at: now,
  }, errors.length && !successes.length ? 502 : 200);
});
