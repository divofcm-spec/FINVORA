
import 'package:flutter/material.dart';

void main() {
  runApp(const FinvoraApp());
}

class FinvoraApp extends StatefulWidget {
  const FinvoraApp({super.key});

  @override
  State<FinvoraApp> createState() => _FinvoraAppState();
}

class _FinvoraAppState extends State<FinvoraApp> {
  bool darkMode = true;
  String language = 'Indonesia';

  final Map<String, Map<String, String>> words = {
    'Indonesia': {
      'home': 'Beranda', 'health': 'Kesehatan Bisnis',
      'simulator': 'Simulasi Keputusan', 'learning': 'Pembelajaran',
      'welcome': 'Selamat datang di FINVORA',
      'overview': 'Ringkasan Keuangan',
      'cash': 'Arus Kas', 'income': 'Pemasukan',
      'expense': 'Pengeluaran', 'balance': 'Saldo',
      'activity': 'Aktivitas Terbaru',
      'empty': 'Belum ada transaksi',
    },
    'English': {
      'home': 'Home', 'health': 'Business Health',
      'simulator': 'Decision Simulator', 'learning': 'Learning',
      'welcome': 'Welcome to FINVORA',
      'overview': 'Financial Overview',
      'cash': 'Cash Flow', 'income': 'Income',
      'expense': 'Expenses', 'balance': 'Balance',
      'activity': 'Recent Activity', 'empty': 'No transactions yet',
    },
    '中文': {
      'home': '首页', 'health': '企业健康',
      'simulator': '决策模拟', 'learning': '学习',
      'welcome': '欢迎使用 FINVORA',
      'overview': '财务概览', 'cash': '现金流',
      'income': '收入', 'expense': '支出',
      'balance': '余额', 'activity': '近期活动',
      'empty': '暂无交易',
    },
    '한국어': {
      'home': '홈', 'health': '사업 건전성',
      'simulator': '의사결정 시뮬레이터', 'learning': '학습',
      'welcome': 'FINVORA에 오신 것을 환영합니다',
      'overview': '재무 개요', 'cash': '현금 흐름',
      'income': '수입', 'expense': '지출',
      'balance': '잔액', 'activity': '최근 활동',
      'empty': '거래 내역이 없습니다',
    },
    '日本語': {
      'home': 'ホーム', 'health': '事業の健全性',
      'simulator': '意思決定シミュレーター', 'learning': '学習',
      'welcome': 'FINVORAへようこそ',
      'overview': '財務概要', 'cash': 'キャッシュフロー',
      'income': '収入', 'expense': '支出',
      'balance': '残高', 'activity': '最近の活動',
      'empty': '取引はまだありません',
    },
    'Deutsch': {
      'home': 'Startseite', 'health': 'Unternehmensgesundheit',
      'simulator': 'Entscheidungssimulator', 'learning': 'Lernen',
      'welcome': 'Willkommen bei FINVORA',
      'overview': 'Finanzübersicht', 'cash': 'Cashflow',
      'income': 'Einnahmen', 'expense': 'Ausgaben',
      'balance': 'Kontostand', 'activity': 'Letzte Aktivitäten',
      'empty': 'Noch keine Transaktionen',
    },
    'Français': {
      'home': 'Accueil', 'health': 'Santé de l’entreprise',
      'simulator': 'Simulation de décision', 'learning': 'Apprentissage',
      'welcome': 'Bienvenue sur FINVORA',
      'overview': 'Aperçu financier', 'cash': 'Flux de trésorerie',
      'income': 'Revenus', 'expense': 'Dépenses',
      'balance': 'Solde', 'activity': 'Activité récente',
      'empty': 'Aucune transaction',
    },
  };

  @override
  Widget build(BuildContext context) {
    final t = words[language]!;
    final scheme = darkMode
        ? const ColorScheme.dark(
            primary: Color(0xFF55D6A5),
            surface: Color(0xFF171D28),
          )
        : ColorScheme.fromSeed(
            seedColor: const Color(0xFF168B68),
            brightness: Brightness.light,
          );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor:
            darkMode ? const Color(0xFF10151F) : const Color(0xFFF3F6F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
        ),
      ),
      home: FinvoraHome(
        text: t,
        language: language,
        darkMode: darkMode,
        onLanguage: (v) => setState(() => language = v),
        onTheme: () => setState(() => darkMode = !darkMode),
      ),
    );
  }
}

class FinvoraHome extends StatefulWidget {
  final Map<String, String> text;
  final String language;
  final bool darkMode;
  final ValueChanged<String> onLanguage;
  final VoidCallback onTheme;

  const FinvoraHome({
    super.key,
    required this.text,
    required this.language,
    required this.darkMode,
    required this.onLanguage,
    required this.onTheme,
  });

  @override
  State<FinvoraHome> createState() => _FinvoraHomeState();
}

class _FinvoraHomeState extends State<FinvoraHome> {
  int selected = 0;

  @override
  Widget build(BuildContext context) {
    final t = widget.text;
    final pages = [
      t['home']!,
      t['health']!,
      t['simulator']!,
      t['learning']!,
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'FINVORA',
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.language),
            onSelected: widget.onLanguage,
            itemBuilder: (_) => [
              for (final l in [
                'Indonesia', 'English', '中文', '한국어',
                '日本語', 'Deutsch', 'Français'
              ])
                PopupMenuItem(value: l, child: Text(l)),
            ],
          ),
          IconButton(
            onPressed: widget.onTheme,
            icon: Icon(widget.darkMode
                ? Icons.light_mode_outlined
                : Icons.dark_mode_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(t['welcome']!,
                  style: const TextStyle(fontSize: 23,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(pages[selected],
                  style: TextStyle(color: Theme.of(context).colorScheme.primary)),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF176B58), Color(0xFF173D50)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t['overview']!,
                        style: const TextStyle(color: Colors.white70)),
                    const SizedBox(height: 18),
                    Text(t['balance']!,
                        style: const TextStyle(color: Colors.white70)),
                    const SizedBox(height: 5),
                    const Text('Rp 0',
                        style: TextStyle(color: Colors.white,
                            fontSize: 32, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Text(t['cash']!,
                        style: const TextStyle(color: Colors.white70)),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(child: _metric(t['income']!, 'Rp 0',
                      Icons.trending_up, Colors.green)),
                  const SizedBox(width: 12),
                  Expanded(child: _metric(t['expense']!, 'Rp 0',
                      Icons.trending_down, Colors.orange)),
                ],
              ),
              const SizedBox(height: 28),
              Text(t['activity']!,
                  style: const TextStyle(fontSize: 18,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      const Icon(Icons.receipt_long_outlined),
                      const SizedBox(width: 12),
                      Expanded(child: Text(t['empty']!)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text('FINVORA • Financial Intelligence',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  )),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (i) => setState(() => selected = i),
        destinations: [
          NavigationDestination(
              icon: const Icon(Icons.dashboard_outlined),
              label: t['home']!),
          NavigationDestination(
              icon: const Icon(Icons.analytics_outlined),
              label: t['health']!),
          NavigationDestination(
              icon: const Icon(Icons.auto_graph),
              label: t['simulator']!),
          NavigationDestination(
              icon: const Icon(Icons.school_outlined),
              label: t['learning']!),
        ],
      ),
    );
  }

  Widget _metric(String title, String value, IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 12),
            Text(title),
            const SizedBox(height: 5),
            Text(value, style: const TextStyle(
                fontWeight: FontWeight.bold, fontSize: 19)),
          ],
        ),
      ),
    );
  }
}
