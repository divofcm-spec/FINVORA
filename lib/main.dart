import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

String activeLanguage = 'Indonesia';
String tr(String s) { final v = _translations[s]; if (v == null || activeLanguage == 'Indonesia') return s; const langs = ['English','中文','日本語','한국어','Deutsch','Français']; final i = langs.indexOf(activeLanguage); return i < 0 ? s : (v[i] ?? s); }
const Map<String, List<String>> _translations = {"Beranda":["Home","首页","ホーム","홈","Startseite","Accueil"],"Keuangan & Transaksi":["Finance & Transactions","财务与交易","財務・取引","재무 및 거래","Finanzen & Transaktionen","Finances et transactions"],"Market Intelligence":["Market Intelligence","市场情报","マーケット情報","시장 인텔리전스","Marktinformationen","Intelligence de marché"],"Portfolio":["Portfolio","投资组合","ポートフォリオ","포트폴리오","Portfolio","Portefeuille"],"MERCIVA AI":["MERCIVA AI","MERCIVA AI","MERCIVA AI","MERCIVA AI","MERCIVA AI","MERCIVA AI"],"Kesehatan Bisnis":["Business Health","企业健康","ビジネス健全性","비즈니스 건전성","Unternehmensgesundheit","Santé de l’entreprise"],"Simulasi Keputusan":["Decision Simulator","决策模拟","意思決定シミュレーター","의사결정 시뮬레이터","Entscheidungssimulation","Simulateur de décision"],"Academy":["Academy","学院","アカデミー","아카데미","Akademie","Académie"],"Profil & Pengaturan":["Profile & Settings","个人资料与设置","プロフィールと設定","프로필 및 설정","Profil & Einstellungen","Profil et paramètres"],"WORKSPACE":["WORKSPACE","工作区","ワークスペース","워크스페이스","ARBEITSBEREICH","ESPACE DE TRAVAIL"],"Demo workspace • Data simulasi":["Demo workspace • Simulated data","演示工作区 • 模拟数据","デモワークスペース • シミュレーションデータ","데모 워크스페이스 • 시뮬레이션 데이터","Demo-Arbeitsbereich • Simulationsdaten","Espace démo • Données simulées"],"Notifikasi":["Notifications","通知","通知","알림","Benachrichtigungen","Notifications"],"Belum ada notifikasi baru.":["No new notifications.","暂无新通知。","新しい通知はありません。","새 알림이 없습니다.","Keine neuen Benachrichtigungen.","Aucune nouvelle notification."],"Tutup":["Close","关闭","閉じる","닫기","Schließen","Fermer"],"Selamat datang di MERCIVA":["Welcome to MERCIVA","欢迎使用 MERCIVA","MERCIVAへようこそ","MERCIVA에 오신 것을 환영합니다","Willkommen bei MERCIVA","Bienvenue sur MERCIVA"],"Ringkasan keuangan Anda dalam satu tempat.":["Your financial overview in one place.","一站式财务概览。","財務情報を一か所で確認できます。","한곳에서 확인하는 재무 요약입니다.","Ihre Finanzübersicht an einem Ort.","Votre aperçu financier en un seul endroit."],"TOTAL NET WORTH":["TOTAL NET WORTH","总净资产","純資産合計","총 순자산","GESAMTVERMÖGEN","PATRIMOINE NET TOTAL"],"Pemasukan":["Income","收入","収入","수입","Einnahmen","Revenus"],"Pengeluaran":["Expenses","支出","支出","지출","Ausgaben","Dépenses"],"Laba bersih":["Net profit","净利润","純利益","순이익","Nettogewinn","Bénéfice net"],"Total pendapatan demo":["Total demo income","演示总收入","デモ総収入","데모 총수입","Demo-Gesamteinnahmen","Revenus totaux de démo"],"Total pengeluaran demo":["Total demo expenses","演示总支出","デモ総支出","데모 총지출","Demo-Gesamtausgaben","Dépenses totales de démo"],"Pendapatan dikurangi biaya":["Income minus expenses","收入减去支出","収入から費用を差し引いた額","수입에서 비용을 뺀 금액","Einnahmen abzüglich Ausgaben","Revenus moins dépenses"],"Ringkasan arus kas":["Cash flow summary","现金流摘要","キャッシュフロー概要","현금 흐름 요약","Cashflow-Übersicht","Résumé des flux de trésorerie"],"Jelajahi MERCIVA":["Explore MERCIVA","探索 MERCIVA","MERCIVAを探索","MERCIVA 둘러보기","MERCIVA entdecken","Explorer MERCIVA"],"Tren dan indikator pasar":["Market trends and indicators","市场趋势与指标","市場動向と指標","시장 동향 및 지표","Markttrends und Indikatoren","Tendances et indicateurs du marché"],"Pantau aset Anda":["Monitor your assets","监控您的资产","資産を管理","자산 모니터링","Überwachen Sie Ihre Vermögenswerte","Suivez vos actifs"],"Asisten finansial":["Financial assistant","财务助手","金融アシスタント","금융 어시스턴트","Finanzassistent","Assistant financier"],"Analisis usaha":["Business analysis","业务分析","事業分析","사업 분석","Geschäftsanalyse","Analyse d’entreprise"],"Uji skenario":["Test scenarios","测试方案","シナリオを試す","시나리오 테스트","Szenarien testen","Tester des scénarios"],"Belajar keuangan":["Learn finance","学习金融","金融を学ぶ","금융 배우기","Finanzen lernen","Apprendre la finance"],"Gunakan saldo virtual untuk menjalankan bisnis simulasi.":["Use virtual funds to run a simulated business.","使用虚拟资金运营模拟业务。","仮想資金でビジネスをシミュレーションします。","가상 자금으로 비즈니스를 시뮬레이션하세요.","Nutzen Sie virtuelles Guthaben für ein simuliertes Unternehmen.","Utilisez un solde virtuel pour gérer une entreprise simulée."],"Catat transaksi":["Record transaction","记录交易","取引を記録","거래 기록","Transaktion erfassen","Enregistrer une transaction"],"Nama transaksi":["Transaction name","交易名称","取引名","거래명","Transaktionsname","Nom de la transaction"],"Nominal (Rp)":["Amount (Rp)","金额 (Rp)","金額 (Rp)","금액 (Rp)","Betrag (Rp)","Montant (Rp)"],"Kategori":["Category","类别","カテゴリー","카테고리","Kategorie","Catégorie"],"Catatan (opsional)":["Note (optional)","备注（可选）","メモ（任意）","메모 (선택)","Notiz (optional)","Note (facultative)"],"Batal":["Cancel","取消","キャンセル","취소","Abbrechen","Annuler"],"Simpan":["Save","保存","保存","저장","Speichern","Enregistrer"],"Isi nama dan nominal yang valid.":["Enter a valid name and amount.","请输入有效的名称和金额。","有効な名前と金額を入力してください。","유효한 이름과 금액을 입력하세요.","Geben Sie einen gültigen Namen und Betrag ein.","Saisissez un nom et un montant valides."],"Saldo demo tidak mencukupi.":["Insufficient demo balance.","演示余额不足。","デモ残高が不足しています。","데모 잔액이 부족합니다.","Demo-Guthaben reicht nicht aus.","Solde démo insuffisant."],"MODE DEMO • UANG VIRTUAL":["DEMO MODE • VIRTUAL MONEY","演示模式 • 虚拟资金","デモモード • 仮想資金","데모 모드 • 가상 자금","DEMOMODUS • VIRTUELLES GELD","MODE DÉMO • ARGENT VIRTUEL"],"Saldo tersedia":["Available balance","可用余额","利用可能残高","사용 가능 잔액","Verfügbares Guthaben","Solde disponible"],"Modal awal":["Opening capital","初始资金","初期資金","초기 자본","Anfangskapital","Capital initial"],"Tambah transaksi":["Add transaction","添加交易","取引を追加","거래 추가","Transaktion hinzufügen","Ajouter une transaction"],"Riwayat transaksi":["Transaction history","交易记录","取引履歴","거래 내역","Transaktionsverlauf","Historique des transactions"],"Reset simulasi?":["Reset simulation?","重置模拟？","シミュレーションをリセットしますか？","시뮬레이션을 초기화할까요?","Simulation zurücksetzen?","Réinitialiser la simulation ?"],"Semua transaksi demo akan dihapus dan saldo kembali ke modal awal.":["All demo transactions will be deleted and the balance will return to the opening capital.","所有演示交易将被删除，余额将恢复为初始资金。","すべてのデモ取引が削除され、残高は初期資金に戻ります。","모든 데모 거래가 삭제되고 잔액이 초기 자본으로 돌아갑니다.","Alle Demo-Transaktionen werden gelöscht und das Guthaben wird auf das Anfangskapital zurückgesetzt.","Toutes les transactions de démo seront supprimées et le solde reviendra au capital initial."],"Belum ada transaksi. Coba catat pembelian atau penjualan pertama Anda.":["No transactions yet. Record your first purchase or sale.","暂无交易。试着记录您的第一笔采购或销售。","取引はまだありません。最初の購入または販売を記録してください。","아직 거래가 없습니다. 첫 구매 또는 판매를 기록해 보세요.","Noch keine Transaktionen. Erfassen Sie Ihren ersten Kauf oder Verkauf.","Aucune transaction. Enregistrez votre premier achat ou vente."],"Hapus":["Delete","删除","削除","삭제","Löschen","Supprimer"],"Mode gelap":["Dark mode","深色模式","ダークモード","다크 모드","Dunkelmodus","Mode sombre"],"Sesuaikan tampilan aplikasi":["Customize app appearance","自定义应用外观","アプリの表示を調整","앱 화면 설정","App-Darstellung anpassen","Personnaliser l’apparence de l’application"],"Bahasa":["Language","语言","言語","언어","Sprache","Langue"],"Keamanan & privasi":["Security & privacy","安全与隐私","セキュリティとプライバシー","보안 및 개인정보","Sicherheit & Datenschutz","Sécurité et confidentialité"],"Pengaturan keamanan (demo)":["Security settings (demo)","安全设置（演示）","セキュリティ設定（デモ）","보안 설정 (데모)","Sicherheitseinstellungen (Demo)","Paramètres de sécurité (démo)"],"Pusat bantuan":["Help center","帮助中心","ヘルプセンター","도움말 센터","Hilfezentrum","Centre d’aide"],"Panduan penggunaan MERCIVA":["MERCIVA user guide","MERCIVA 使用指南","MERCIVAの使い方","MERCIVA 사용 안내","MERCIVA-Benutzerhandbuch","Guide d’utilisation de MERCIVA"],"Tentang MERCIVA":["About MERCIVA","关于 MERCIVA","MERCIVAについて","MERCIVA 정보","Über MERCIVA","À propos de MERCIVA"],"Financial Intelligence Platform":["Financial Intelligence Platform","金融智能平台","金融インテリジェンスプラットフォーム","금융 인텔리전스 플랫폼","Plattform für Finanzintelligenz","Plateforme d’intelligence financière"],"Market overview":["Market overview","市场概览","市場概要","시장 개요","Marktübersicht","Aperçu du marché"],"Watchlist":["Watchlist","自选列表","ウォッチリスト","관심 목록","Beobachtungsliste","Liste de suivi"],"Asset allocation":["Asset allocation","资产配置","資産配分","자산 배분","Vermögensaufteilung","Allocation d’actifs"],"My assets":["My assets","我的资产","保有資産","내 자산","Meine Vermögenswerte","Mes actifs"],"Business Health Score":["Business Health Score","企业健康评分","ビジネス健全性スコア","비즈니스 건전성 점수","Unternehmensgesundheits-Score","Score de santé de l’entreprise"],"Baik":["Good","良好","良好","양호","Gut","Bon"],"Positif":["Positive","正向","プラス","긍정적","Positiv","Positif"],"Negatif":["Negative","负向","マイナス","부정적","Negativ","Négatif"],"Perlu dipantau":["Needs monitoring","需要关注","要注意","모니터링 필요","Muss überwacht werden","À surveiller"],"Insight dari transaksi demo":["Insights from demo transactions","演示交易洞察","デモ取引からの洞察","데모 거래 인사이트","Einblicke aus Demo-Transaktionen","Analyses des transactions de démo"],"Atur skenario bulanan":["Set monthly scenario","设置月度方案","月次シナリオを設定","월간 시나리오 설정","Monatliches Szenario festlegen","Définir un scénario mensuel"],"HASIL SIMULASI":["SIMULATION RESULT","模拟结果","シミュレーション結果","시뮬레이션 결과","SIMULATIONSERGEBNIS","RÉSULTAT DE LA SIMULATION"],"MERCIVA Assistant":["MERCIVA Assistant","MERCIVA 助手","MERCIVAアシスタント","MERCIVA 어시스턴트","MERCIVA-Assistent","Assistant MERCIVA"],"Contoh pertanyaan":["Suggested questions","示例问题","質問例","예시 질문","Beispielfragen","Exemples de questions"],"Cara membuat anggaran":["How to make a budget","如何制定预算","予算の立て方","예산 세우는 방법","So erstellen Sie ein Budget","Comment établir un budget"],"Apa itu arus kas?":["What is cash flow?","什么是现金流？","キャッシュフローとは？","현금 흐름이란?","Was ist Cashflow?","Qu’est-ce que le flux de trésorerie ?"],"Jelaskan diversifikasi":["Explain diversification","解释分散投资","分散投資を説明","분산투자 설명","Diversifikation erklären","Expliquer la diversification"],"Tanyakan tentang keuangan...":["Ask about finance...","询问财务问题...","金融について質問...","금융에 대해 질문...","Fragen Sie zur Finanzwelt...","Posez une question financière..."]};


void main() { WidgetsFlutterBinding.ensureInitialized(); DemoLedger.instance.load(); runApp(const FinvoraApp()); }

class DemoTransaction {
  final String id, title, category, note;
  final double amount;
  final bool isIncome;
  final DateTime date;
  DemoTransaction({required this.id, required this.title, required this.category, required this.amount, required this.isIncome, required this.date, this.note = ''});
}
class DemoLedger extends ChangeNotifier {
  static final DemoLedger instance = DemoLedger._();
  DemoLedger._();
  double openingBalance = 100000000;
  String businessType = 'Kuliner';
  final List<DemoTransaction> transactions = [];
  final Map<String, int> stock = {};
  final Map<String, double> stockUnitCost = {};
  bool loaded = false;
  double costOfGoodsSold = 0;
  double get income => transactions.where((t) => t.isIncome).fold(0.0, (a,t) => a+t.amount);
  double get expense => transactions.where((t) => !t.isIncome).fold(0.0, (a,t) => a+t.amount);
  double get balance => openingBalance + income - expense;
  double get operatingExpense => transactions.where((t) => !t.isIncome && t.category != 'Persediaan' && t.category != 'Aset').fold(0.0,(a,t)=>a+t.amount);
  double get assetValue => transactions.where((t)=>!t.isIncome && t.category=='Aset').fold(0.0,(a,t)=>a+t.amount);
  double get profit => income - operatingExpense - costOfGoodsSold;
  double get inventoryValue => stock.entries.fold(0.0, (a,e) => a + e.value * (stockUnitCost[e.key] ?? 0));
  double get netWorth => balance + inventoryValue + assetValue;
  Future<void> load() async {
    if (loaded) return;
    final p = await SharedPreferences.getInstance();
    openingBalance = p.getDouble('finvora_opening') ?? 100000000;
    businessType = p.getString('finvora_business_type') ?? 'Kuliner';
    costOfGoodsSold = p.getDouble('finvora_cogs') ?? 0;
    final raw = p.getString('finvora_transactions');
    if (raw != null) { try { final list=jsonDecode(raw) as List; transactions.addAll(list.map((e)=>DemoTransaction(id:e['id'],title:e['title'],category:e['category'],note:e['note']??'',amount:(e['amount'] as num).toDouble(),isIncome:e['isIncome'],date:DateTime.parse(e['date'])))); } catch (_) { transactions.clear(); } }
    final rawStock=p.getString('finvora_stock');
    if(rawStock!=null){try{final data=jsonDecode(rawStock) as Map<String,dynamic>;for(final e in data.entries){stock[e.key]=(e.value['qty'] as num).toInt();stockUnitCost[e.key]=(e.value['cost'] as num).toDouble();}}catch(_){stock.clear();stockUnitCost.clear();}}
    loaded=true;notifyListeners();
  }
  Future<void> _save() async {
    final p=await SharedPreferences.getInstance();
    await p.setDouble('finvora_opening',openingBalance);
    await p.setDouble('finvora_cogs',costOfGoodsSold);
    await p.setString('finvora_business_type',businessType);
    await p.setString('finvora_transactions',jsonEncode(transactions.map((t)=>{'id':t.id,'title':t.title,'category':t.category,'note':t.note,'amount':t.amount,'isIncome':t.isIncome,'date':t.date.toIso8601String()}).toList()));
    final data=<String,dynamic>{};for(final key in stock.keys){data[key]={'qty':stock[key]??0,'cost':stockUnitCost[key]??0};}
    await p.setString('finvora_stock',jsonEncode(data));
  }
  void setBusinessType(String v){businessType=v;_save();notifyListeners();}
  void setOpeningBalance(double v){if(v>0&&transactions.isEmpty){openingBalance=v;_save();notifyListeners();}}
  void add(DemoTransaction t){transactions.insert(0,t);_save();notifyListeners();}
  void remove(String id){transactions.removeWhere((t)=>t.id==id);_save();notifyListeners();}
  bool buyStock(String name,int qty,double cost){
    if(name.trim().isEmpty||qty<=0||cost<=0||cost>balance)return false;
    final old=stock[name]??0;final oldValue=old*(stockUnitCost[name]??0);
    stock[name]=old+qty;stockUnitCost[name]=(oldValue+cost)/(old+qty);
    add(DemoTransaction(id:DateTime.now().microsecondsSinceEpoch.toString(),title:'Pembelian stok: $name',category:'Persediaan',amount:cost,isIncome:false,date:DateTime.now(),note:'$qty unit ditambahkan ke stok'));return true;
  }
  bool sellStock(String name,int qty,double sale){
    final available=stock[name]??0;if(name.trim().isEmpty||qty<=0||qty>available||sale<=0)return false;
    stock[name]=available-qty;
    costOfGoodsSold += qty*(stockUnitCost[name]??0);
    add(DemoTransaction(id:DateTime.now().microsecondsSinceEpoch.toString(),title:'Penjualan: $name',category:'Penjualan',amount:sale,isIncome:true,date:DateTime.now(),note:'$qty unit terjual'));_save();notifyListeners();return true;
  }
  void reset(){transactions.clear();stock.clear();stockUnitCost.clear();openingBalance=100000000;businessType='Kuliner';costOfGoodsSold=0;_save();notifyListeners();}
}
String rupiah(double n) => 'Rp ' + n.round().toString();


const mint = Color(0xFFD6AD70); // Champagne gold
const darkBg = Color(0xFF0A0E1C); // Midnight navy
const darkCard = Color(0xFF151B2E);
const ivory = Color(0xFFF2EEE7);
const slateBlue = Color(0xFF68738C);


class FinvoraLogoMark extends StatelessWidget {
  final double size;
  const FinvoraLogoMark({super.key, this.size = 40});
  @override
  Widget build(BuildContext context) => SizedBox(
    width: size,
    height: size,
    child: Image.asset('assets/merciva_logo.png', fit: BoxFit.contain),
  );
}

class FinvoraApp extends StatefulWidget {
  const FinvoraApp({super.key});
  @override State<FinvoraApp> createState() => _FinvoraAppState();
}
class _FinvoraAppState extends State<FinvoraApp> {
  bool dark = true;
  String language = 'Indonesia';
  @override Widget build(BuildContext context) => MaterialApp(
    title: 'MERCIVA', debugShowCheckedModeBanner: false,
    themeMode: dark ? ThemeMode.dark : ThemeMode.light,
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: mint, brightness: Brightness.light), scaffoldBackgroundColor: ivory),
    darkTheme: ThemeData(useMaterial3: true, colorScheme: const ColorScheme.dark(primary: mint, secondary: const Color(0xFFC9CDD6), surface: darkCard), scaffoldBackgroundColor: darkBg),
    home: FinvoraShell(dark: dark, language: language, onTheme: () => setState(() => dark = !dark), onLanguage: (v) => setState(() { language = v; activeLanguage = v; })),
  );
}

const navNames = ['Beranda','Bisnis & Operasional','Keuangan & Transaksi','Portfolio','Market Intelligence','MERCIVA AI','Simulasi Keputusan','Academy','Profil & Pengaturan'];
const navIcons = [Icons.grid_view_rounded,Icons.storefront_outlined,Icons.receipt_long,Icons.account_balance_wallet_outlined,Icons.query_stats_rounded,Icons.auto_awesome,Icons.tune_rounded,Icons.school_outlined,Icons.person_outline_rounded];

class FinvoraShell extends StatefulWidget {
  final bool dark; final String language; final VoidCallback onTheme; final ValueChanged<String> onLanguage;
  const FinvoraShell({super.key,required this.dark,required this.language,required this.onTheme,required this.onLanguage});
  @override State<FinvoraShell> createState()=>_FinvoraShellState();
}
class _FinvoraShellState extends State<FinvoraShell> {
  int selected=0;
  void go(int i)=>setState(()=>selected=i);
  @override Widget build(BuildContext context) {
    final wide=MediaQuery.sizeOf(context).width>=850;
    final pages=<Widget>[
      DashboardPage(onGo:go),const BusinessPage(),const TransactionsPage(),const PortfolioPage(),const MarketPage(),const AiPage(),
      const SimulatorPage(),const AcademyPage(),
      ProfilePage(dark:widget.dark,language:widget.language,onTheme:widget.onTheme,onLanguage:widget.onLanguage),
    ];
    return Scaffold(
      appBar: (wide || selected != 0) ? AppBar(automaticallyImplyLeading:false,title:Row(children:[
        const FinvoraLogoMark(size:34),
        const SizedBox(width:10),const Text('MERCIVA',style:TextStyle(fontWeight:FontWeight.w900,letterSpacing:2)),
        const SizedBox(width:8),Text(tr('• Financial Intelligence'),style:TextStyle(fontSize:11,color:Theme.of(context).colorScheme.onSurface.withOpacity(.55))),
      ]),actions:[IconButton(onPressed:()=>showDialog(context:context,builder:(c)=>AlertDialog(title:const Text('Notifikasi'),content:const Text('Belum ada notifikasi baru.'),actions:[TextButton(onPressed:()=>Navigator.pop(c),child:const Text('Tutup'))])),icon:const Icon(Icons.notifications_none_rounded)),const SizedBox(width:8)]) : null,
      body:Row(children:[
        if(wide) Container(width:230,decoration:BoxDecoration(border:Border(right:BorderSide(color:Theme.of(context).dividerColor.withOpacity(.3)))),child:Column(children:[
          const Padding(padding:EdgeInsets.fromLTRB(18,20,18,12),child:Align(alignment:Alignment.centerLeft,child:Text('WORKSPACE',style:TextStyle(fontSize:10,letterSpacing:1.5,color:Colors.grey,fontWeight:FontWeight.bold)))),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 9),
              children: List.generate(
                navNames.length,
                (i) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: ListTile(
                    selected: selected == i,
                    selectedTileColor: mint.withOpacity(.12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
                    leading: Icon(navIcons[i], color: selected == i ? mint : null, size: 20),
                    title: Text(tr(navNames[i]), style: const TextStyle(fontSize: 12)),
                    onTap: () => go(i),
                  ),
                ),
              ),
            ),
          ),
          const Padding(padding:EdgeInsets.all(14),child:Text('Demo workspace • Data simulasi',style:TextStyle(fontSize:10,color:Colors.grey))),
        ])),
        Expanded(child:AnimatedSwitcher(duration:const Duration(milliseconds:200),child:KeyedSubtree(key:ValueKey(selected),child:pages[selected]))),
      ]),
      bottomNavigationBar: wide ? null : NavigationBar(
        selectedIndex: selected < 4 ? selected : 4,
        onDestinationSelected: (i) {
          if (i < 4) {
            go(i);
          } else {
            showModalBottomSheet(
              context: context,
              builder: (c) => SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(5, (j) {
                    final k = j + 4;
                    return ListTile(
                      leading: Icon(navIcons[k]),
                      title: Text(tr(navNames[k])),
                      onTap: () {
                        Navigator.pop(c);
                        go(k);
                      },
                    );
                  }),
                ),
              ),
            );
          }
        },
        destinations: [
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: tr('Home')),
          NavigationDestination(icon: Icon(Icons.receipt_long), label: tr('Transaksi')),
          NavigationDestination(icon: Icon(Icons.query_stats_rounded), label: tr('Market')),
          NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), label: tr('Portfolio')),
          NavigationDestination(icon: Icon(Icons.auto_awesome), label: tr('AI')),
          NavigationDestination(icon: Icon(Icons.apps_rounded), label: tr('Lainnya')),
        ],
      ),
    );
  }
}

class Frame extends StatelessWidget {
  final String title,subtitle; final Widget child;
  const Frame({super.key,required this.title,required this.subtitle,required this.child});
  @override Widget build(BuildContext context)=>SingleChildScrollView(padding:EdgeInsets.all(MediaQuery.sizeOf(context).width<600?17:28),child:Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:1200),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Text(title,style:const TextStyle(fontSize:25,fontWeight:FontWeight.w800)),const SizedBox(height:5),
    Text(subtitle,style:TextStyle(color:Theme.of(context).colorScheme.onSurface.withOpacity(.58))),const SizedBox(height:22),child,
  ]))));
}
class TransactionsPage extends StatefulWidget {
  const TransactionsPage({super.key});
  @override State<TransactionsPage> createState()=>_TransactionsPageState();
}
class _TransactionsPageState extends State<TransactionsPage> {
  final titleCtrl=TextEditingController();
  final amountCtrl=TextEditingController();
  final noteCtrl=TextEditingController();
  bool isIncome=false;
  String category='Operasional';
  @override void dispose(){titleCtrl.dispose();amountCtrl.dispose();noteCtrl.dispose();super.dispose();}
  Future<void> addTransaction() async {
    titleCtrl.clear(); amountCtrl.clear(); noteCtrl.clear(); isIncome=false; category='Operasional';
    final ok=await showDialog<bool>(context:context,builder:(dialogContext)=>StatefulBuilder(builder:(context,setModal)=>AlertDialog(
      title:const Text('Catat transaksi'),
      content:SingleChildScrollView(child:Column(mainAxisSize:MainAxisSize.min,children:[
        SegmentedButton<bool>(segments:const [ButtonSegment(value:false,label:Text('Pengeluaran'),icon:Icon(Icons.north_east)),ButtonSegment(value:true,label:Text('Pendapatan'),icon:Icon(Icons.south_west))],selected:{isIncome},onSelectionChanged:(v)=>setModal(() { isIncome=v.first; category=isIncome?'Penjualan':'Operasional'; })),
        const SizedBox(height:12),
        TextField(controller:titleCtrl,decoration:const InputDecoration(labelText:'Nama transaksi',hintText:'Contoh: Beli bahan baku')),
        TextField(controller:amountCtrl,keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:const InputDecoration(labelText:'Nominal (Rp)',hintText:'Contoh: 250000')),
        const SizedBox(height:8),
        DropdownButtonFormField<String>(value:category,decoration:const InputDecoration(labelText:'Kategori'),items:(isIncome?['Penjualan','Jasa','Pendapatan lain']:['Persediaan','Produksi','Gaji','Operasional','Sewa','Transportasi','Pemasaran','Aset','Ekspansi','Lainnya']).map((v)=>DropdownMenuItem(value:v,child:Text(tr(v)))).toList(),onChanged:(v)=>setModal(()=>category=v??category)),
        TextField(controller:noteCtrl,decoration:const InputDecoration(labelText:'Catatan (opsional)')),
      ])),
      actions:[TextButton(onPressed:()=>Navigator.pop(dialogContext,false),child:const Text('Batal')),FilledButton(onPressed:()=>Navigator.pop(dialogContext,true),child:const Text('Simpan'))],
    )));
    if(ok!=true)return;
    final title=titleCtrl.text.trim();
    final amount=double.tryParse(amountCtrl.text.replaceAll('.','').replaceAll(',','.').trim());
    if(title.isEmpty||amount==null||amount<=0){if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Isi nama dan nominal yang valid.')));return;}
    if(!isIncome&&amount>DemoLedger.instance.balance){if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Saldo demo tidak mencukupi.')));return;}
    DemoLedger.instance.add(DemoTransaction(id:DateTime.now().microsecondsSinceEpoch.toString(),title:title,category:category,amount:amount,isIncome:isIncome,date:DateTime.now(),note:noteCtrl.text.trim()));
  }
  @override Widget build(BuildContext context)=>AnimatedBuilder(animation:DemoLedger.instance,builder:(context,_) {
    final ledger=DemoLedger.instance;
    return Frame(title:tr('Keuangan & Transaksi'),subtitle:tr('Gunakan saldo virtual untuk menjalankan bisnis simulasi.'),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Card(child:Padding(padding:const EdgeInsets.all(17),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const Row(children:[Icon(Icons.science_outlined,color:mint),SizedBox(width:8),Text('MODE DEMO • UANG VIRTUAL',style:TextStyle(color:mint,fontWeight:FontWeight.bold,fontSize:11))]),
        const SizedBox(height:12),const Text('Saldo tersedia',style:TextStyle(color:Colors.grey,fontSize:12)),
        Text(rupiah(ledger.balance),style:const TextStyle(fontSize:27,fontWeight:FontWeight.w900)),
        const SizedBox(height:12),Row(children:[Expanded(child:Text('Modal awal\n'+rupiah(ledger.openingBalance),style:const TextStyle(fontSize:11))),Expanded(child:Text('Pendapatan\n'+rupiah(ledger.income),style:const TextStyle(color:mint,fontSize:11))),Expanded(child:Text('Pengeluaran\n'+rupiah(ledger.expense),style:const TextStyle(color:Colors.orange,fontSize:11)))]),
      ]))),
      const SizedBox(height:12),SizedBox(width:double.infinity,child:FilledButton.icon(onPressed:addTransaction,icon:const Icon(Icons.add),label:const Text('Tambah transaksi'))),
      const SizedBox(height:16),Row(children:[const Expanded(child:Text('Riwayat transaksi',style:TextStyle(fontWeight:FontWeight.bold,fontSize:17))),TextButton.icon(onPressed:()=>showDialog(context:context,builder:(c)=>AlertDialog(title:const Text('Reset simulasi?'),content:const Text('Semua transaksi demo akan dihapus dan saldo kembali ke modal awal.'),actions:[TextButton(onPressed:()=>Navigator.pop(c),child:const Text('Batal')),FilledButton(onPressed:(){DemoLedger.instance.reset();Navigator.pop(c);},child:const Text('Reset'))])),icon:const Icon(Icons.restart_alt),label:const Text('Reset'))]),
      if(ledger.transactions.isEmpty) const Card(child:Padding(padding:EdgeInsets.all(22),child:Center(child:Text('Belum ada transaksi. Coba catat pembelian atau penjualan pertama Anda.',textAlign:TextAlign.center,style:TextStyle(color:Colors.grey)))))
      else ...ledger.transactions.map((t)=>Card(child:ListTile(leading:CircleAvatar(backgroundColor:(t.isIncome?mint:Colors.orange).withOpacity(.14),child:Icon(t.isIncome?Icons.south_west:Icons.north_east,color:t.isIncome?mint:Colors.orange)),title:Text(t.title,style:const TextStyle(fontWeight:FontWeight.bold)),subtitle:Text(t.category+' • '+t.date.day.toString()+'/'+t.date.month.toString()),trailing:Row(mainAxisSize:MainAxisSize.min,children:[Text((t.isIncome?'+ ':'− ')+rupiah(t.amount),style:TextStyle(fontWeight:FontWeight.bold,color:t.isIncome?mint:Colors.orange)),if(t.category!='Persediaan' && t.category!='Penjualan') IconButton(tooltip:'Hapus',onPressed:()=>DemoLedger.instance.remove(t.id),icon:const Icon(Icons.delete_outline,size:19)) else const SizedBox(width:48)])))),
      const Disclaimer(),
    ]));
  });
}

class DashboardPage extends StatelessWidget {
  final ValueChanged<int> onGo;
  const DashboardPage({super.key,required this.onGo});
  @override Widget build(BuildContext context)=>AnimatedBuilder(
    animation:DemoLedger.instance,
    builder:(context,_) {
      final l=DemoLedger.instance;
      final w=MediaQuery.sizeOf(context).width;
      final compact=w<600;
      return Container(
        decoration:const BoxDecoration(gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[Color(0xFF10172D),Color(0xFF151B2E),Color(0xFF0A0E1C)])),
        child:Stack(children:[
          Positioned(top:0,left:0,right:0,height:compact?340:420,child:CustomPaint(painter:FinvoraSkylinePainter())),
          SafeArea(bottom:false,child:SingleChildScrollView(
            padding:EdgeInsets.fromLTRB(compact?18:28,compact?8:22,compact?18:28,compact?14:28),
            child:Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:850),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Row(children:[
                FinvoraLogoMark(size:compact?40:48),const SizedBox(width:9),
                Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                  Text('MERCIVA',style:TextStyle(fontSize:compact?22:26,fontWeight:FontWeight.w900,letterSpacing:1.2,color:Colors.white)),
                  const Text('Build. Manage. Grow.',style:TextStyle(fontSize:10,color:Color(0xFFB9B4A9))),
                ])),
                _roundHeaderButton(Icons.notifications_none_rounded),
                const SizedBox(width:8),_roundHeaderButton(Icons.person_outline_rounded),
              ]),
              SizedBox(height:compact?22:30),
              Text('Selamat datang,',style:TextStyle(fontSize:compact?16:19,color:Color(0xFFF2EEE7))),
              Text('Pengusaha Muda! 👑',style:TextStyle(fontSize:compact?22:28,fontWeight:FontWeight.w900,color:Colors.white)),
              const SizedBox(height:5),
              Text('Terus kembangkan bisnismu menuju kesuksesan!',style:TextStyle(fontSize:compact?12:14,color:Color(0xFFB9B4A9))),
              SizedBox(height:compact?17:22),
              GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:2,mainAxisSpacing:10,crossAxisSpacing:10,childAspectRatio:compact?2.15:2.4,children:[
                _GlowMetric(icon:Icons.account_balance_wallet_rounded,title:'Modal tersedia',value:rupiah(l.balance),colors:[Color(0xFF202B45),Color(0xFF10172D)]),
                _GlowMetric(icon:Icons.trending_up_rounded,title:'Laba bersih',value:rupiah(l.profit),colors:[Color(0xFF252D3B),Color(0xFF151B2E)]),
                _GlowMetric(icon:Icons.bar_chart_rounded,title:'Pendapatan',value:rupiah(l.income),colors:[Color(0xFF252A40),Color(0xFF10172D)]),
                _GlowMetric(icon:Icons.south_east_rounded,title:'Pengeluaran',value:rupiah(l.expense),colors:[Color(0xFF302B39),Color(0xFF151B2E)]),
              ]),
              SizedBox(height:compact?15:20),
              _DashboardPanel(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                Row(children:[const Icon(Icons.query_stats_rounded,color:Color(0xFFD6AD70),size:22),const SizedBox(width:8),const Expanded(child:Text('Performa Bisnis',style:TextStyle(color:Colors.white,fontSize:16,fontWeight:FontWeight.w800))),_smallPill('30 Hari')]),
                const SizedBox(height:10),SizedBox(height:compact?142:180,child:CustomPaint(painter:FinvoraDashboardChart(),child:const SizedBox.expand())),
                const SizedBox(height:4),const Row(mainAxisAlignment:MainAxisAlignment.center,children:[
                  _LegendDot(color:Color(0xFFD6AD70),label:'Pendapatan'),SizedBox(width:18),_LegendDot(color:Color(0xFF9B8B70),label:'Laba'),
                ]),
              ])),
              SizedBox(height:compact?13:18),
              _DashboardPanel(child:Row(children:[
                Container(width:48,height:48,decoration:BoxDecoration(color:const Color(0xFF303B55),borderRadius:BorderRadius.circular(14)),child:Icon(_businessTypeIcon(l.businessType),color:Colors.white,size:25)),
                const SizedBox(width:11),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                  const Text('JENIS USAHA AKTIF',style:TextStyle(color:Color(0xFFD6AD70),fontSize:9,fontWeight:FontWeight.bold,letterSpacing:.8)),
                  const SizedBox(height:4),Text(l.businessType,style:const TextStyle(color:Colors.white,fontWeight:FontWeight.w800,fontSize:14)),
                  const Text('Bisnis simulasi Anda',style:TextStyle(color:Color(0xFFB9B4A9),fontSize:10)),
                ])),
                _smallPill('Aktif',green:true),
              ])),
              SizedBox(height:compact?15:20),
              Row(children:[const Icon(Icons.bolt_rounded,color:Color(0xFFFFC44D),size:22),const SizedBox(width:7),const Expanded(child:Text('Menu Cepat',style:TextStyle(color:Colors.white,fontSize:16,fontWeight:FontWeight.w800))),TextButton(onPressed:()=>onGo(1),child:const Text('Lihat Semua  ›',style:TextStyle(color:Color(0xFFB9B4A9),fontSize:11)))]),
              GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:4,mainAxisSpacing:8,crossAxisSpacing:8,childAspectRatio:compact ? .94 : 1.15,children:[
                _QuickAction(icon:Icons.shopping_cart_outlined,label:'Beli Stok',onTap:()=>onGo(1)),
                _QuickAction(icon:Icons.precision_manufacturing_outlined,label:'Produksi',onTap:()=>onGo(1)),
                _QuickAction(icon:Icons.sell_outlined,label:'Jual Produk',onTap:()=>onGo(1)),
                _QuickAction(icon:Icons.account_balance_wallet_outlined,label:'Keuangan',onTap:()=>onGo(2)),
                _QuickAction(icon:Icons.groups_2_outlined,label:'Gaji',onTap:()=>onGo(1)),
                _QuickAction(icon:Icons.campaign_outlined,label:'Pemasaran',onTap:()=>onGo(1)),
                _QuickAction(icon:Icons.apartment_rounded,label:'Ekspansi',onTap:()=>onGo(1)),
                _QuickAction(icon:Icons.analytics_outlined,label:'Laporan',onTap:()=>onGo(3)),
              ]),
              const SizedBox(height:10),
              const Text('Data simulasi • Belum terhubung ke layanan keuangan nyata',style:TextStyle(fontSize:9,color:Color(0xFF68738C))),
            ]))),
          )),
        ]),
      );
    });
}
Widget _roundHeaderButton(IconData icon)=>Container(width:37,height:37,decoration:BoxDecoration(color:Colors.white.withOpacity(.08),shape:BoxShape.circle,border:Border.all(color:Colors.white.withOpacity(.16))),child:Icon(icon,color:Colors.white,size:20));
Widget _smallPill(String text,{bool green=false})=>Container(padding:const EdgeInsets.symmetric(horizontal:10,vertical:6),decoration:BoxDecoration(color:(green?const Color(0xFF8C744E):const Color(0xFF303B55)).withOpacity(.3),borderRadius:BorderRadius.circular(20),border:Border.all(color:green?const Color(0xFFD6AD70):const Color(0xFF68738C).withOpacity(.5))),child:Text(text,style:TextStyle(color:green?const Color(0xFFF2EEE7):Colors.white,fontSize:10,fontWeight:FontWeight.w700)));
class _GlowMetric extends StatelessWidget {
  final IconData icon;final String title,value;final List<Color> colors;
  const _GlowMetric({required this.icon,required this.title,required this.value,required this.colors});
  @override Widget build(BuildContext context)=>Container(padding:const EdgeInsets.symmetric(horizontal:11,vertical:10),decoration:BoxDecoration(gradient:LinearGradient(colors:colors),borderRadius:BorderRadius.circular(17),border:Border.all(color:Colors.white.withOpacity(.13)),boxShadow:[BoxShadow(color:colors.first.withOpacity(.18),blurRadius:12,offset:const Offset(0,5))]),child:Row(children:[
    Icon(icon,color:colors.first==const Color(0xFFD6AD70)?const Color(0xFFD6AD70):const Color(0xFFD6AD70),size:26),const SizedBox(width:8),Expanded(child:Column(mainAxisAlignment:MainAxisAlignment.center,crossAxisAlignment:CrossAxisAlignment.start,children:[
      Text(title,style:const TextStyle(color:Color(0xFFF2EEE7),fontSize:10),maxLines:1,overflow:TextOverflow.ellipsis),
      const SizedBox(height:4),FittedBox(fit:BoxFit.scaleDown,alignment:Alignment.centerLeft,child:Text(value,style:const TextStyle(color:Colors.white,fontSize:compactValueFont,fontWeight:FontWeight.w900))),
    ])),
  ]));
}
const double compactValueFont=13;
class _DashboardPanel extends StatelessWidget {
  final Widget child;const _DashboardPanel({required this.child});
  @override Widget build(BuildContext context)=>Container(width:double.infinity,padding:const EdgeInsets.all(13),decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xE8151B2E),Color(0xE810172D)]),borderRadius:BorderRadius.circular(20),border:Border.all(color:const Color(0xFF68738C).withOpacity(.48)),boxShadow:[BoxShadow(color:Colors.black.withOpacity(.18),blurRadius:12,offset:const Offset(0,5))]),child:child);
}
class _LegendDot extends StatelessWidget {
  final Color color;final String label;const _LegendDot({required this.color,required this.label});
  @override Widget build(BuildContext context)=>Row(children:[Container(width:8,height:8,decoration:BoxDecoration(color:color,shape:BoxShape.circle)),const SizedBox(width:5),Text(label,style:const TextStyle(color:Color(0xFFF2EEE7),fontSize:10))]);
}
class _QuickAction extends StatelessWidget {
  final IconData icon;final String label;final VoidCallback onTap;
  const _QuickAction({required this.icon,required this.label,required this.onTap});
  @override Widget build(BuildContext context)=>Material(color:const Color(0xFF151B2E),borderRadius:BorderRadius.circular(15),child:InkWell(onTap:onTap,borderRadius:BorderRadius.circular(15),child:Container(decoration:BoxDecoration(borderRadius:BorderRadius.circular(15),border:Border.all(color:const Color(0xFF68738C).withOpacity(.35))),padding:const EdgeInsets.symmetric(horizontal:4,vertical:9),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
    Icon(icon,color:const Color(0xFFD6AD70),size:23),const SizedBox(height:7),Text(label,textAlign:TextAlign.center,maxLines:2,style:const TextStyle(color:Colors.white,fontSize:9,fontWeight:FontWeight.w600)),
  ]))));
}
class FinvoraSkylinePainter extends CustomPainter {
  @override void paint(Canvas canvas,Size size){
    final wash=Paint()..shader=const LinearGradient(colors:[Color(0x00D6AD70),Color(0x443B3A35),Color(0x0010172D)],begin:Alignment.topLeft,end:Alignment.bottomRight).createShader(Offset.zero&size);
    canvas.drawRect(Offset.zero&size,wash);
    final haze=Paint()..color=const Color(0xFF68738C).withOpacity(.18);
    canvas.drawCircle(Offset(size.width*.78,size.height*.3),size.width*.35,haze);
    final p=Paint()..color=const Color(0xFF10172D).withOpacity(.82);
    final buildings=[Rect.fromLTWH(size.width*.50,size.height*.35,size.width*.10,size.height*.55),Rect.fromLTWH(size.width*.62,size.height*.20,size.width*.12,size.height*.70),Rect.fromLTWH(size.width*.77,size.height*.31,size.width*.09,size.height*.59),Rect.fromLTWH(size.width*.88,size.height*.14,size.width*.12,size.height*.76),Rect.fromLTWH(size.width*.35,size.height*.48,size.width*.12,size.height*.42)];
    for(final b in buildings){canvas.drawRRect(RRect.fromRectAndRadius(b,const Radius.circular(3)),p);final win=Paint()..color=const Color(0x66D6AD70).withOpacity(.24);for(var y=b.top+12;y<b.bottom-8;y+=18){for(var x=b.left+8;x<b.right-5;x+=13){canvas.drawRect(Rect.fromLTWH(x,y,4,6),win);}}}
    final wave=Path()..moveTo(0,size.height*.86)..quadraticBezierTo(size.width*.45,size.height*.72,size.width,size.height*.82)..lineTo(size.width,size.height)..lineTo(0,size.height)..close();
    canvas.drawPath(wave,Paint()..color=const Color(0xFF0A0E1C).withOpacity(.58));
  }
  @override bool shouldRepaint(covariant CustomPainter oldDelegate)=>false;
}
class FinvoraDashboardChart extends CustomPainter {
  @override void paint(Canvas canvas,Size size){
    final grid=Paint()..color=const Color(0xFF68738C).withOpacity(.18)..strokeWidth=1;
    for(var i=0;i<4;i++){final y=size.height*i/3;canvas.drawLine(Offset(0,y),Offset(size.width,y),grid);}
    const a=[.78,.57,.62,.35,.46,.58,.42,.43,.22],b=[.91,.75,.72,.59,.57,.75,.63,.55,.39];
    void draw(List<double> values,Color color){
      final path=Path();for(var i=0;i<values.length;i++){final p=Offset(size.width*i/(values.length-1),size.height*values[i]);if(i==0){path.moveTo(p.dx,p.dy);}else{path.lineTo(p.dx,p.dy);}}
      canvas.drawPath(path,Paint()..color=color..strokeWidth=2.8..style=PaintingStyle.stroke..strokeCap=StrokeCap.round..strokeJoin=StrokeJoin.round);
      for(var i=0;i<values.length;i++){canvas.drawCircle(Offset(size.width*i/(values.length-1),size.height*values[i]),3,Paint()..color=color);}
    }
    draw(a,const Color(0xFFD6AD70));draw(b,const Color(0xFF9B8B70));
  }
  @override bool shouldRepaint(covariant CustomPainter oldDelegate)=>false;
}
class Metric extends StatelessWidget {
  final String title,value,note;final IconData icon;final Color color;
  const Metric({super.key,required this.title,required this.value,required this.note,required this.icon,required this.color});
  @override Widget build(BuildContext context)=>Card(child:Padding(padding:const EdgeInsets.all(15),child:Row(children:[
    CircleAvatar(backgroundColor:color.withOpacity(.14),child:Icon(icon,color:color)),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisAlignment:MainAxisAlignment.center,children:[
      Text(title,style:const TextStyle(fontSize:11,color:Colors.grey)),Text(value,style:const TextStyle(fontSize:19,fontWeight:FontWeight.w800)),Text(note,style:const TextStyle(fontSize:10,color:Colors.grey)),
    ])),
  ])));
}
class CashCard extends StatelessWidget {
  const CashCard({super.key});
  @override Widget build(BuildContext context)=>Card(child:Padding(padding:const EdgeInsets.all(17),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    const Row(children:[Text('Arus kas mingguan',style:TextStyle(fontWeight:FontWeight.bold)),Spacer(),Text('7 hari terakhir',style:TextStyle(fontSize:10,color:Colors.grey))]),const SizedBox(height:18),
    SizedBox(height:105,child:Row(crossAxisAlignment:CrossAxisAlignment.end,children:List.generate(7,(i)=>Expanded(child:Padding(padding:const EdgeInsets.symmetric(horizontal:7),child:Column(mainAxisAlignment:MainAxisAlignment.end,children:[
      Expanded(child:Align(alignment:Alignment.bottomCenter,child:FractionallySizedBox(heightFactor:[.4,.58,.48,.72,.55,.84,.68][i],widthFactor:.62,child:Container(decoration:BoxDecoration(color:i==5?mint:mint.withOpacity(.32),borderRadius:BorderRadius.circular(6)))))),
      const SizedBox(height:7),Text(['Sen','Sel','Rab','Kam','Jum','Sab','Min'][i],style:const TextStyle(fontSize:10,color:Colors.grey)),
    ])))))),
  ])));
}
class Feature extends StatelessWidget {
  final IconData icon;final String title,desc;final VoidCallback tap;
  const Feature({super.key,required this.icon,required this.title,required this.desc,required this.tap});
  @override Widget build(BuildContext context)=>Card(child:InkWell(onTap:tap,borderRadius:BorderRadius.circular(18),child:Padding(padding:const EdgeInsets.all(13),child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisAlignment:MainAxisAlignment.center,children:[
    Icon(icon,color:mint,size:24),const Spacer(),Text(title,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:12)),const SizedBox(height:4),Text(desc,style:const TextStyle(fontSize:10,color:Colors.grey)),
  ]))));
}

class MarketPage extends StatefulWidget {
  const MarketPage({super.key});
  @override State<MarketPage> createState() => _MarketPageState();
}

class _MarketPageState extends State<MarketPage> {
  static const _base = 'https://gpmuqkrsntscmfmumkke.supabase.co/rest/v1';
  static const _key = 'sb_publishable_4TOW43UzJ_u7Nix2V5V7Rw_mZCnmGG5';
  static const _muted = Color(0xFF8992A8);
  List<Map<String,dynamic>> _quotes = [];
  List<Map<String,dynamic>> _candles = [];
  Map<String,dynamic> _feed = {};
  String _symbol = 'BBCA', _interval = '1d';
  bool _loading = true;
  String? _error;
  Timer? _timer;
  @override void initState() { super.initState(); _refresh(); _timer = Timer.periodic(const Duration(seconds: 60), (_) => _refresh(silent: true)); }
  @override void dispose() { _timer?.cancel(); super.dispose(); }
  Future<List<Map<String,dynamic>>> _rows(String table, String query) async {
    final response = await http.get(Uri.parse(_base + '/' + table + '?' + query), headers: {'apikey': _key, 'Accept': 'application/json'});
    if (response.statusCode != 200) throw Exception('HTTP ' + response.statusCode.toString() + ' (' + table + ')');
    return (jsonDecode(response.body) as List).cast<Map<String,dynamic>>();
  }
  Future<void> _refresh({bool silent = false}) async {
    if (!silent && mounted) setState(() { _loading = true; _error = null; });
    try {
      final results = await Future.wait([_rows('market_quotes','select=*&order=symbol.asc'), _rows('market_feed_status','select=*&id=eq.1')]);
      final quotes = results[0]; final feed = results[1].isEmpty ? <String,dynamic>{} : results[1].first;
      final chosen = quotes.any((q) => q['symbol'] == _symbol) ? _symbol : (quotes.isEmpty ? _symbol : quotes.first['symbol'].toString());
      final candles = await _rows('market_candles','select=*&symbol=eq.' + Uri.encodeQueryComponent(chosen) + '&interval=eq.' + _interval + '&order=candle_time.asc&limit=120');
      if (!mounted) return; setState(() { _quotes = quotes; _feed = feed; _candles = candles; _symbol = chosen; _loading = false; _error = null; });
    } catch (e) { if (mounted) setState(() { _loading = false; _error = e.toString(); }); }
  }
  String _price(dynamic value, dynamic currency) { if (value == null) return '—'; final n = double.tryParse(value.toString()); return n == null ? '—' : (currency == null ? '' : currency.toString() + ' ') + n.toStringAsFixed(n.abs() >= 1000 ? 2 : 4); }
  @override Widget build(BuildContext context) {
    final feedOk = _feed['connection_status'] == 'connected';
    final matches = _quotes.where((q) => q['symbol'] == _symbol).toList();
    final q = matches.isEmpty ? <String,dynamic>{} : matches.first;
    final pct = double.tryParse((q['change_percent'] ?? '').toString());
    final status = (_feed['data_status'] ?? 'unavailable').toString().toUpperCase().replaceAll('_',' ');
    return Frame(title: tr('Market Intelligence'), subtitle: 'Pantau aset dan indikator pasar dari sumber data terverifikasi.', child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Card(child: Padding(padding: const EdgeInsets.all(15), child: Row(children: [
        Icon(feedOk ? Icons.cloud_done_outlined : Icons.cloud_off_outlined, color: feedOk ? mint : Colors.orangeAccent), const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(feedOk ? 'Market feed terhubung' : 'Market data belum tersedia', style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          Text(feedOk ? 'Provider: ' + (_feed['provider'] ?? '—').toString() + ' • ' + status : 'Backend MERCIVA terhubung, tetapi penyedia data belum dikonfigurasi. Tidak ada harga simulasi.', style: const TextStyle(color: _muted,fontSize: 10)),
          const SizedBox(height: 7), _MarketTag(label: feedOk ? status : 'FEED NOT CONFIGURED'),
          if (_feed['last_success_at'] != null) Text('Provider update: ' + _feed['last_success_at'].toString(), style: const TextStyle(color: _muted,fontSize: 9)),
        ])), IconButton(onPressed: _loading ? null : () => _refresh(), icon: const Icon(Icons.refresh)),
      ]))),
      if (_error != null) Padding(padding: const EdgeInsets.all(6), child: Text('Gagal membaca backend: ' + _error!, style: const TextStyle(color: Colors.orangeAccent,fontSize: 10))),
      const SizedBox(height: 14), const Text('Market overview',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17)),
      Card(child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        DropdownButtonFormField<String>(value: _quotes.any((x) => x['symbol'] == _symbol) ? _symbol : null, hint: const Text('Pilih instrumen'), items: _quotes.map((x) => DropdownMenuItem(value: x['symbol'].toString(),child: Text(x['symbol'].toString() + ' • ' + x['display_name'].toString()))).toList(), onChanged: (v) async { if (v == null) return; setState(() { _symbol = v; _loading = true; }); try { final rows = await _rows('market_candles','select=*&symbol=eq.' + Uri.encodeQueryComponent(v) + '&interval=eq.' + _interval + '&order=candle_time.asc&limit=120'); if (mounted) setState(() { _candles = rows; _loading = false; }); } catch (e) { if (mounted) setState(() { _candles = []; _loading = false; _error = e.toString(); }); } }, decoration: const InputDecoration(border: OutlineInputBorder(),isDense: true)),
        const SizedBox(height: 12), Row(children: [Expanded(child: Text(_price(q['price'],q['currency']),style: const TextStyle(fontSize: 22,fontWeight: FontWeight.w800))), if (pct != null) Text((pct >= 0 ? '+' : '') + pct.toStringAsFixed(2) + '%',style: TextStyle(color: pct >= 0 ? mint : Colors.redAccent,fontWeight: FontWeight.bold))]),
        Text('Source: ' + (q['source'] ?? '—').toString() + ' • ' + (q['data_status'] ?? 'unavailable').toString(),style: const TextStyle(color: _muted,fontSize: 9)),
        const SizedBox(height: 12), Row(children: [const Expanded(child: Text('Price history',style: TextStyle(fontWeight: FontWeight.bold))), DropdownButton<String>(value: _interval, items: const ['1d','1w','1mo'].map((x) => DropdownMenuItem(value:x,child:Text(x))).toList(), onChanged: (v) async { if (v == null) return; setState(() { _interval = v; _loading = true; }); try { final rows = await _rows('market_candles','select=*&symbol=eq.' + Uri.encodeQueryComponent(_symbol) + '&interval=eq.' + v + '&order=candle_time.asc&limit=120'); if (mounted) setState(() { _candles = rows; _loading = false; }); } catch (e) { if (mounted) setState(() { _candles = []; _loading = false; _error = e.toString(); }); } })]),
        Container(height: 145,width: double.infinity,alignment: Alignment.center,decoration: BoxDecoration(color: darkBg.withOpacity(.35),borderRadius: BorderRadius.circular(10)),child: _candles.length > 1 ? CustomPaint(size: const Size(double.infinity,140),painter: _MarketLinePainter(_candles.map((x) => double.tryParse(x['close'].toString()) ?? 0).toList())) : const Text('Belum ada candle historis dari provider',style: TextStyle(color:_muted,fontSize:10))),
        Text(_candles.length.toString() + ' candles • sumber: ' + (_candles.isEmpty ? '—' : _candles.first['source'].toString()),style: const TextStyle(color:_muted,fontSize:9)),
      ]))),
      const SizedBox(height: 14), const Text('Watchlist',style: TextStyle(fontWeight: FontWeight.bold,fontSize:17)),
      Text(_quotes.length.toString() + ' instrumen • harga hanya dari feed backend',style: const TextStyle(color:_muted,fontSize:10)),
      if (_loading && _quotes.isEmpty) const Center(child:CircularProgressIndicator()) else if (_quotes.isEmpty) const Card(child:Padding(padding:EdgeInsets.all(16),child:Text('Belum ada harga. Feed provider belum dikonfigurasi.',style:TextStyle(color:_muted,fontSize:11)))) else ..._quotes.map((x) { final p = double.tryParse((x['change_percent'] ?? '').toString()); return Card(child:ListTile(onTap:() { setState(() { _symbol = x['symbol'].toString(); }); _refresh(silent:true); },title:Text(x['symbol'].toString() + ' • ' + x['display_name'].toString(),style:const TextStyle(fontSize:12,fontWeight:FontWeight.bold)),subtitle:Text((x['exchange_code'] ?? x['asset_class']).toString() + ' • ' + (x['data_status'] ?? 'unavailable').toString(),style:const TextStyle(color:_muted,fontSize:9)),trailing:Column(mainAxisAlignment:MainAxisAlignment.center,crossAxisAlignment:CrossAxisAlignment.end,children:[Text(_price(x['price'],x['currency']),style:const TextStyle(fontWeight:FontWeight.bold,fontSize:11)),Text(p == null ? '—' : ((p >= 0 ? '+' : '') + p.toStringAsFixed(2) + '%'),style:TextStyle(color:p == null ? _muted : (p >= 0 ? mint : Colors.redAccent),fontSize:10))]))); }),
      const SizedBox(height:8), const Text('Data kosong atau provider terputus akan ditampilkan apa adanya; MERCIVA tidak membuat angka pasar perkiraan.',style:TextStyle(color:_muted,fontSize:10,height:1.4)),
    ]));
  }
}

class _MarketTag extends StatelessWidget { final String label; const _MarketTag({required this.label}); @override Widget build(BuildContext context) => Container(padding: const EdgeInsets.symmetric(horizontal:8,vertical:5),decoration:BoxDecoration(color:Colors.white.withOpacity(.10),borderRadius:BorderRadius.circular(6)),child:Text(label,style:const TextStyle(color:Colors.white70,fontSize:8,fontWeight:FontWeight.bold))); }
class _MarketLinePainter extends CustomPainter { final List<double> values; _MarketLinePainter(this.values); @override void paint(Canvas canvas,Size size) { if (values.length < 2) return; final lo=values.reduce((a,b)=>a<b?a:b), hi=values.reduce((a,b)=>a>b?a:b), range=(hi-lo).abs()<0.000001?1.0:hi-lo; final path=Path(); for(var i=0;i<values.length;i++){final x=i*size.width/(values.length-1), y=size.height-8-((values[i]-lo)/range)*(size.height-16); if(i==0){path.moveTo(x,y);}else{path.lineTo(x,y);}} canvas.drawPath(path,Paint()..color=mint..style=PaintingStyle.stroke..strokeWidth=2.2..strokeCap=StrokeCap.round); } @override bool shouldRepaint(covariant _MarketLinePainter old)=>old.values!=values; }
class MarketStat extends StatelessWidget {
  final String name,value,change;const MarketStat({super.key,required this.name,required this.value,required this.change});
  @override Widget build(BuildContext context)=>SizedBox(width:MediaQuery.sizeOf(context).width<600?double.infinity:215,child:Card(child:Padding(padding:const EdgeInsets.all(15),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Text(name,style:const TextStyle(color:Colors.grey,fontSize:11)),const SizedBox(height:7),Text(value,style:const TextStyle(fontSize:21,fontWeight:FontWeight.w800)),Text(change,style:const TextStyle(color:mint,fontWeight:FontWeight.bold,fontSize:11)),
  ]))));
}
class Watch extends StatelessWidget {
  final String name,symbol,price,change;const Watch({super.key,required this.name,required this.symbol,required this.price,required this.change});
  @override Widget build(BuildContext context)=>Card(child:ListTile(leading:const CircleAvatar(backgroundColor:Color(0x2242D6A0),child:Icon(Icons.show_chart,color:mint)),title:Text(tr(name),style:const TextStyle(fontWeight:FontWeight.bold)),subtitle:Text(symbol),trailing:Column(mainAxisAlignment:MainAxisAlignment.center,crossAxisAlignment:CrossAxisAlignment.end,children:[Text(price,style:const TextStyle(fontWeight:FontWeight.bold)),Text(change,style:const TextStyle(color:mint,fontSize:11))])));
}
class LinePainter extends CustomPainter {
  @override void paint(Canvas canvas,Size size){
    final grid=Paint()..color=Colors.grey.withOpacity(.2)..strokeWidth=1;
    for(var i=0;i<4;i++){final y=size.height*i/3;canvas.drawLine(Offset(0,y),Offset(size.width,y),grid);}
    const v=[.75,.63,.68,.44,.5,.34,.48,.26,.33,.14,.21,.08,.18];final path=Path();
    for(var i=0;i<v.length;i++){final p=Offset(size.width*i/(v.length-1),size.height*v[i]);if(i==0){path.moveTo(p.dx,p.dy);}else{path.lineTo(p.dx,p.dy);}}
    canvas.drawPath(path,Paint()..color=mint..strokeWidth=3..style=PaintingStyle.stroke..strokeCap=StrokeCap.round..strokeJoin=StrokeJoin.round);
  }
  @override bool shouldRepaint(covariant CustomPainter old)=>false;
}

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});
  @override Widget build(BuildContext context)=>AnimatedBuilder(animation:DemoLedger.instance,builder:(context,_) {
    final l=DemoLedger.instance;
    final total=l.netWorth;
    int pct(double v)=>total<=0?0:((v/total)*100).round().clamp(0,100);
    return Frame(title:tr('Portfolio'),subtitle:'Ringkasan kas dan aset usaha berdasarkan transaksi demo.',child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Card(child:Padding(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const Text('TOTAL ASET BERSIH (DEMO)',style:TextStyle(fontSize:10,color:Colors.grey,letterSpacing:1)),
        const SizedBox(height:8),Text(rupiah(total),style:const TextStyle(fontSize:29,fontWeight:FontWeight.w900)),
        Text('Laba / rugi operasional: '+rupiah(l.profit),style:TextStyle(color:l.profit>=0?mint:Colors.orange,fontWeight:FontWeight.bold,fontSize:12)),
      ]))),
      const SizedBox(height:18),const Text('Komposisi aset',style:TextStyle(fontWeight:FontWeight.bold,fontSize:17)),const SizedBox(height:10),
      Allocation(name:'Kas tersedia',amount:rupiah(l.balance),percent:pct(l.balance),color:mint),
      Allocation(name:'Persediaan',amount:rupiah(l.inventoryValue),percent:pct(l.inventoryValue),color:const Color(0xFF7FA8FF)),
      Allocation(name:'Aset / peralatan',amount:rupiah(l.assetValue),percent:pct(l.assetValue),color:const Color(0xFFFFB45C)),
      const SizedBox(height:12),const InfoBox(title:'Sumber data',body:'Nilai kas, persediaan, dan aset dihitung dari transaksi yang Anda catat. Utang dan penyusutan belum dimodelkan pada versi demo ini.'),
      const Disclaimer(),
    ]));
  });
}
class Allocation extends StatelessWidget {
  final String name,amount;final int percent;final Color color;
  const Allocation({super.key,required this.name,required this.amount,required this.percent,required this.color});
  @override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.only(bottom:15),child:Column(children:[
    Row(children:[Expanded(child:Text(name,style:const TextStyle(fontWeight:FontWeight.w600))),Text(amount,style:const TextStyle(fontWeight:FontWeight.bold)),const SizedBox(width:8),Text('$percent%',style:const TextStyle(color:Colors.grey,fontSize:11))]),
    const SizedBox(height:7),ClipRRect(borderRadius:BorderRadius.circular(20),child:LinearProgressIndicator(value:percent/100,minHeight:8,color:color,backgroundColor:Colors.grey.withOpacity(.15))),
  ]));
}

class AiPage extends StatefulWidget {
  const AiPage({super.key});@override State<AiPage> createState()=>_AiPageState();
}
class _AiPageState extends State<AiPage>{
  final input=TextEditingController();final messages=<String>['Halo! Saya MERCIVA AI. Saya dapat membantu menjelaskan konsep keuangan, anggaran, dan skenario bisnis.'];
  @override void dispose(){input.dispose();super.dispose();}
  void send(){final s=input.text.trim();if(s.isEmpty)return;setState((){messages.add('Anda: '+s);messages.add('MERCIVA AI • ANALISIS DEMO: Saldo tersedia '+rupiah(DemoLedger.instance.balance)+'. Total pendapatan '+rupiah(DemoLedger.instance.income)+', pengeluaran '+rupiah(DemoLedger.instance.expense)+', dan laba/rugi '+rupiah(DemoLedger.instance.profit)+'. '+(DemoLedger.instance.profit>=0?'Saat ini simulasi mencatat surplus. Pantau biaya dan pertahankan arus kas positif.':'Saat ini simulasi mencatat defisit. Evaluasi pengeluaran dan tingkatkan pendapatan.')+' Analisis ini memakai perhitungan lokal, bukan AI online.' );input.clear();});}
  @override Widget build(BuildContext context)=>Frame(title:tr('MERCIVA AI'),subtitle:tr('Asisten untuk memahami konsep dan keputusan finansial.'),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Card(child:Padding(padding:const EdgeInsets.all(17),child:Column(children:[
      const Row(children:[CircleAvatar(backgroundColor:Color(0x2242D6A0),child:Icon(Icons.auto_awesome,color:mint)),SizedBox(width:10),Text('MERCIVA Assistant',style:TextStyle(fontWeight:FontWeight.bold)),Spacer(),Chip(label:Text('DEMO'))]),
      const SizedBox(height:12),for(final m in messages)Container(width:double.infinity,margin:const EdgeInsets.only(bottom:8),padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:Theme.of(context).scaffoldBackgroundColor,borderRadius:BorderRadius.circular(13)),child:Text(m,style:const TextStyle(fontSize:13))),
      Row(children:[Expanded(child:TextField(controller:input,onSubmitted:(_)=>send(),decoration:const InputDecoration(hintText:'Tanyakan tentang keuangan...',border:OutlineInputBorder(),isDense:true))),const SizedBox(width:8),IconButton.filled(onPressed:send,icon:const Icon(Icons.send))]),
    ]))),
    const SizedBox(height:14),const Text('Contoh pertanyaan',style:TextStyle(fontWeight:FontWeight.bold)),
    Wrap(spacing:8,children:['Cara membuat anggaran','Apa itu arus kas?','Jelaskan diversifikasi'].map((s)=>ActionChip(label:Text(s),onPressed:()=>setState(()=>input.text=s))).toList()),
    const Disclaimer(),
  ]));
}

IconData _businessTypeIcon(String v){switch(v){case 'Kuliner':return Icons.restaurant_rounded;case 'Retail / Toko':return Icons.storefront_rounded;case 'Kafe / Restoran':return Icons.local_cafe_rounded;case 'Fashion':return Icons.checkroom_rounded;case 'Manufaktur':return Icons.precision_manufacturing_rounded;case 'Pertanian':return Icons.agriculture_rounded;case 'Jasa / Konsultan':return Icons.support_agent_rounded;case 'E-commerce':return Icons.shopping_cart_checkout_rounded;case 'Teknologi':return Icons.devices_rounded;case 'Konstruksi':return Icons.construction_rounded;case 'Pendidikan':return Icons.school_rounded;default:return Icons.business_center_rounded;}}
class BusinessPage extends StatefulWidget { const BusinessPage({super.key}); @override State<BusinessPage> createState()=>_BusinessPageState(); }
class _BusinessPageState extends State<BusinessPage> {
  static const types=['Kuliner','Retail / Toko','Kafe / Restoran','Fashion','Manufaktur','Pertanian','Jasa / Konsultan','E-commerce','Teknologi','Konstruksi','Pendidikan','Lainnya'];
  Future<void> _simpleEntry(String title,String category,{bool income=false}) async {
    final name=TextEditingController(text:title),amount=TextEditingController(),note=TextEditingController();
    final ok=await showDialog<bool>(context:context,builder:(c)=>AlertDialog(title:Text(title),content:SingleChildScrollView(child:Column(mainAxisSize:MainAxisSize.min,children:[
      TextField(controller:name,decoration:const InputDecoration(labelText:'Keterangan')),
      TextField(controller:amount,keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:const InputDecoration(labelText:'Nominal (Rp)')),
      TextField(controller:note,decoration:const InputDecoration(labelText:'Catatan')),
    ])),actions:[TextButton(onPressed:()=>Navigator.pop(c,false),child:const Text('Batal')),FilledButton(onPressed:()=>Navigator.pop(c,true),child:const Text('Simpan'))]));
    if(ok==true){final n=double.tryParse(amount.text.replaceAll('.','').replaceAll(',','.').trim());if(n==null||n<=0||(!income&&n>DemoLedger.instance.balance)){if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Nominal tidak valid atau saldo tidak cukup.')));}else{DemoLedger.instance.add(DemoTransaction(id:DateTime.now().microsecondsSinceEpoch.toString(),title:name.text.trim().isEmpty?title:name.text.trim(),category:category,amount:n,isIncome:income,date:DateTime.now(),note:note.text.trim()));}}
    name.dispose();amount.dispose();note.dispose();
  }
  Future<void> _stockEntry({required bool sale}) async {
    final item=TextEditingController(),qty=TextEditingController(),amount=TextEditingController();
    final ok=await showDialog<bool>(context:context,builder:(c)=>AlertDialog(title:Text(sale?'Catat penjualan':'Pembelian bahan / stok'),content:Column(mainAxisSize:MainAxisSize.min,children:[
      TextField(controller:item,decoration:const InputDecoration(labelText:'Nama barang / produk')),
      TextField(controller:qty,keyboardType:TextInputType.number,decoration:const InputDecoration(labelText:'Jumlah unit')),
      TextField(controller:amount,keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:InputDecoration(labelText:sale?'Total penjualan (Rp)':'Total pembelian (Rp)')),
    ]),actions:[TextButton(onPressed:()=>Navigator.pop(c,false),child:const Text('Batal')),FilledButton(onPressed:()=>Navigator.pop(c,true),child:const Text('Simpan'))]));
    if(ok==true){final q=int.tryParse(qty.text.trim())??0;final a=double.tryParse(amount.text.replaceAll('.','').replaceAll(',','.').trim())??0;final ok=sale?DemoLedger.instance.sellStock(item.text.trim(),q,a):DemoLedger.instance.buyStock(item.text.trim(),q,a);if(!ok&&mounted)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(sale?'Stok tidak cukup atau data penjualan tidak valid.':'Pembelian gagal. Periksa saldo dan jumlah.')));}
    item.dispose();qty.dispose();amount.dispose();
  }
  Future<void> _capital() async {
    final c=TextEditingController(text:DemoLedger.instance.openingBalance.round().toString());
    final ok=await showDialog<bool>(context:context,builder:(x)=>AlertDialog(title:const Text('Atur modal awal'),content:TextField(controller:c,keyboardType:TextInputType.number,decoration:const InputDecoration(labelText:'Modal awal (Rp)')),actions:[TextButton(onPressed:()=>Navigator.pop(x,false),child:const Text('Batal')),FilledButton(onPressed:()=>Navigator.pop(x,true),child:const Text('Simpan'))]));
    if(ok==true){final n=double.tryParse(c.text.replaceAll('.','').replaceAll(',','.'));if(n!=null&&n>0)DemoLedger.instance.setOpeningBalance(n);}c.dispose();
  }
  @override Widget build(BuildContext context)=>AnimatedBuilder(animation:DemoLedger.instance,builder:(context,_) {
    final l=DemoLedger.instance;
    return Frame(title:'Bisnis & Operasional',subtitle:'Pilih bidang usaha dan jalankan aktivitas bisnis dengan modal demo.',child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const Text('PROFIL USAHA',style:TextStyle(fontSize:10,letterSpacing:1.2,color:mint,fontWeight:FontWeight.bold)),
        const SizedBox(height:8),const Text('Jenis usaha',style:TextStyle(fontWeight:FontWeight.bold)),
        DropdownButtonFormField<String>(value:l.businessType,items:types.map((v)=>DropdownMenuItem(value:v,child:Row(children:[Icon(_businessTypeIcon(v),color:mint,size:20),const SizedBox(width:10),Text(v)]))).toList(),selectedItemBuilder:(context)=>types.map((v)=>Row(children:[Icon(_businessTypeIcon(v),color:mint,size:19),const SizedBox(width:9),Text(v)])).toList(),onChanged:(v){if(v!=null)l.setBusinessType(v);},decoration:const InputDecoration(border:OutlineInputBorder(),prefixIcon:Icon(Icons.storefront_outlined))),
        const SizedBox(height:12),Row(children:[Expanded(child:Text('Modal awal\n'+rupiah(l.openingBalance),style:const TextStyle(fontSize:12))),Expanded(child:Text('Kas tersedia\n'+rupiah(l.balance),style:const TextStyle(fontSize:12,fontWeight:FontWeight.bold,color:mint))),IconButton(onPressed:l.transactions.isEmpty?_capital:null,icon:const Icon(Icons.edit_outlined),tooltip:'Ubah modal awal')]),
        const Text('Modal awal dapat diubah sebelum transaksi pertama.',style:TextStyle(fontSize:10,color:Colors.grey)),
      ]))),
      const SizedBox(height:14),const Text('Kelola aktivitas usaha',style:TextStyle(fontSize:17,fontWeight:FontWeight.bold)),const SizedBox(height:8),
      GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:MediaQuery.sizeOf(context).width>650?3:2,childAspectRatio:1.7,crossAxisSpacing:9,mainAxisSpacing:9,children:[
        _ActionTile(icon:Icons.shopping_basket_outlined,title:'Beli bahan / stok',subtitle:'Tambah persediaan',onTap:()=>_stockEntry(sale:false)),
        _ActionTile(icon:Icons.point_of_sale_outlined,title:'Penjualan',subtitle:'Kurangi stok, tambah kas',onTap:()=>_stockEntry(sale:true)),
        _ActionTile(icon:Icons.precision_manufacturing_outlined,title:'Biaya produksi',subtitle:'Bahan, tenaga, proses',onTap:()=>_simpleEntry('Biaya produksi','Produksi')),
        _ActionTile(icon:Icons.people_alt_outlined,title:'Gaji karyawan',subtitle:'Pengeluaran SDM',onTap:()=>_simpleEntry('Pembayaran gaji','Gaji')),
        _ActionTile(icon:Icons.campaign_outlined,title:'Pemasaran',subtitle:'Promosi dan iklan',onTap:()=>_simpleEntry('Biaya pemasaran','Pemasaran')),
        _ActionTile(icon:Icons.receipt_long_outlined,title:'Operasional',subtitle:'Sewa, listrik, logistik',onTap:()=>_simpleEntry('Biaya operasional','Operasional')),
        _ActionTile(icon:Icons.precision_manufacturing,title:'Aset / peralatan',subtitle:'Pembelian perlengkapan',onTap:()=>_simpleEntry('Pembelian aset / peralatan','Aset')),
        _ActionTile(icon:Icons.apartment_outlined,title:'Ekspansi cabang',subtitle:'Renovasi dan pembukaan',onTap:()=>_simpleEntry('Biaya ekspansi cabang','Ekspansi')),
        _ActionTile(icon:Icons.trending_up,title:'Pendapatan lain',subtitle:'Pemasukan non-penjualan',onTap:()=>_simpleEntry('Pendapatan lain','Pendapatan lain',income:true)),
      ]),
      const SizedBox(height:18),const Text('Persediaan saat ini',style:TextStyle(fontSize:17,fontWeight:FontWeight.bold)),
      if(l.stock.isEmpty) const Card(child:Padding(padding:EdgeInsets.all(16),child:Text('Belum ada stok. Gunakan “Beli bahan / stok” untuk menambahkan barang.',style:TextStyle(color:Colors.grey))))
      else ...l.stock.entries.map((e)=>Card(child:ListTile(leading:const Icon(Icons.inventory_2_outlined,color:mint),title:Text(e.key),subtitle:Text('Nilai perkiraan: '+rupiah(e.value*(l.stockUnitCost[e.key]??0))),trailing:Text('${e.value} unit',style:const TextStyle(fontWeight:FontWeight.bold))))),
      Card(child:Padding(padding:const EdgeInsets.all(15),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const Text('Ringkasan usaha',style:TextStyle(fontWeight:FontWeight.bold)),const SizedBox(height:10),
        _summary('Total pemasukan',rupiah(l.income),mint),_summary('Total pengeluaran',rupiah(l.expense),Colors.orange),_summary('Laba / rugi simulasi',rupiah(l.profit),l.profit>=0?mint:Colors.orange),_summary('Nilai persediaan',rupiah(l.inventoryValue),Colors.blueAccent),
      ]))),const Disclaimer(),
    ]));
  });
  Widget _summary(String a,String b,Color c)=>Padding(padding:const EdgeInsets.symmetric(vertical:5),child:Row(children:[Expanded(child:Text(a,style:const TextStyle(fontSize:12))),Text(b,style:TextStyle(fontWeight:FontWeight.bold,color:c))]));
}
class _ActionTile extends StatelessWidget {
  final IconData icon;final String title,subtitle;final VoidCallback onTap;
  const _ActionTile({required this.icon,required this.title,required this.subtitle,required this.onTap});
  @override Widget build(BuildContext context)=>Card(child:InkWell(borderRadius:BorderRadius.circular(16),onTap:onTap,child:Padding(padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisAlignment:MainAxisAlignment.center,children:[Icon(icon,color:mint,size:23),const SizedBox(height:8),Text(title,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:12)),Text(subtitle,style:const TextStyle(color:Colors.grey,fontSize:10))]))));
}
class Health extends StatelessWidget {
  final String name,status,detail;final double value;final Color color;
  const Health({super.key,required this.name,required this.status,required this.detail,required this.value,required this.color});
  @override Widget build(BuildContext context)=>Card(child:Padding(padding:const EdgeInsets.all(15),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Row(children:[Expanded(child:Text(name,style:const TextStyle(fontWeight:FontWeight.bold))),Text(status,style:TextStyle(color:color,fontWeight:FontWeight.bold))]),
    const SizedBox(height:5),Text(detail,style:const TextStyle(color:Colors.grey,fontSize:11)),const SizedBox(height:9),
    ClipRRect(borderRadius:BorderRadius.circular(20),child:LinearProgressIndicator(value:value,minHeight:7,color:color,backgroundColor:Colors.grey.withOpacity(.15))),
  ])));
}
class InfoBox extends StatelessWidget {
  final String title,body;const InfoBox({super.key,required this.title,required this.body});
  @override Widget build(BuildContext context)=>Card(child:ListTile(leading:const Icon(Icons.lightbulb_outline,color:mint),title:Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),subtitle:Text(body)));
}

class SimulatorPage extends StatefulWidget { const SimulatorPage({super.key}); @override State<SimulatorPage> createState()=>_SimulatorPageState(); }
class _SimulatorPageState extends State<SimulatorPage> {
  double salesChange=10,costChange=5,expansion=0;
  @override Widget build(BuildContext context)=>AnimatedBuilder(animation:DemoLedger.instance,builder:(context,_) {
    final l=DemoLedger.instance;
    final projectedIncome=l.income*(1+salesChange/100);
    final projectedCost=l.operatingExpense*(1+costChange/100)+l.costOfGoodsSold;
    final projectedProfit=projectedIncome-projectedCost-expansion;
    final afterCash=l.balance-expansion;
    return Frame(title:tr('Simulasi Keputusan'),subtitle:'Uji perubahan penjualan, biaya, dan rencana ekspansi berdasarkan transaksi demo.',child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Card(child:Padding(padding:const EdgeInsets.all(17),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const Text('ASUMSI SKENARIO',style:TextStyle(fontSize:10,letterSpacing:1.2,color:mint,fontWeight:FontWeight.bold)),
        const SizedBox(height:12),_slider('Perubahan penjualan',salesChange,-50,100,(v)=>setState(()=>salesChange=v),'${salesChange.toStringAsFixed(0)}%'),
        _slider('Perubahan biaya operasional',costChange,-30,80,(v)=>setState(()=>costChange=v),'${costChange.toStringAsFixed(0)}%'),
        _slider('Anggaran ekspansi',expansion,0,l.balance.clamp(0,1000000000).toDouble(),(v)=>setState(()=>expansion=v),rupiah(expansion)),
      ]))),
      const SizedBox(height:12),Card(child:Padding(padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const Text('HASIL PROYEKSI',style:TextStyle(fontSize:10,letterSpacing:1.2,color:mint,fontWeight:FontWeight.bold)),
        const SizedBox(height:8),Text(rupiah(projectedProfit),style:TextStyle(fontSize:29,fontWeight:FontWeight.w900,color:projectedProfit>=0?mint:Colors.orange)),
        const Text('Estimasi hasil setelah perubahan asumsi dan anggaran ekspansi.',style:TextStyle(fontSize:11,color:Colors.grey)),
        const Divider(height:24),_resultRow('Proyeksi pendapatan',rupiah(projectedIncome)),_resultRow('Proyeksi biaya + HPP',rupiah(projectedCost)),_resultRow('Kas setelah anggaran ekspansi',rupiah(afterCash)),
      ]))),
      if(l.transactions.isEmpty) const InfoBox(title:'Belum ada dasar transaksi',body:'Catat pembelian, biaya, dan penjualan di menu Bisnis atau Keuangan agar simulasi memakai data usaha Anda.'),
      const Disclaimer(),
    ]));
  });
  Widget _slider(String label,double value,double min,double max,ValueChanged<double> change,String display)=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Row(children:[Expanded(child:Text(label,style:const TextStyle(fontWeight:FontWeight.w600))),Text(display,style:const TextStyle(color:mint,fontWeight:FontWeight.bold))]),
    Slider(value:value.clamp(min,max).toDouble(),min:min,max:max>min?max:min+1,onChanged:change),
  ]);
  Widget _resultRow(String a,String b)=>Padding(padding:const EdgeInsets.symmetric(vertical:5),child:Row(children:[Expanded(child:Text(a,style:const TextStyle(fontSize:12))),Text(b,style:const TextStyle(fontSize:12,fontWeight:FontWeight.bold))]));
}
class AcademyPage extends StatelessWidget {
  const AcademyPage({super.key});
  @override Widget build(BuildContext context)=>Frame(title:tr('MERCIVA Academy'),subtitle:tr('Materi singkat untuk membangun pemahaman finansial.'),child:Column(children:[
    Course(icon:Icons.account_balance_wallet_outlined,category:'DASAR KEUANGAN',title:'Membangun anggaran pribadi',body:'Pahami pemasukan, pengeluaran, dana darurat, dan tujuan keuangan.',duration:'3 menit • Pemula',content:'Anggaran membantu kita mengetahui ke mana uang digunakan.\n\nMulailah dengan mencatat seluruh pemasukan. Setelah itu, kelompokkan pengeluaran menjadi kebutuhan pokok, kewajiban, tabungan, dan keinginan.\n\nBandingkan rencana dengan pengeluaran sebenarnya setiap minggu. Jika pengeluaran melebihi rencana, cari kategori yang bisa disesuaikan. Anggaran bukan sekadar membatasi uang, tetapi membantu mengambil keputusan dengan lebih sadar.'),
    Course(icon:Icons.show_chart,category:'PASAR & INVESTASI',title:'Mengenal risiko dan imbal hasil',body:'Pelajari risiko, diversifikasi, dan horizon waktu.',duration:'3 menit • Pemula',content:'Imbal hasil adalah keuntungan atau kerugian dari suatu investasi. Risiko adalah kemungkinan hasil yang diterima berbeda dari harapan, termasuk kemungkinan kehilangan sebagian nilai investasi.\n\nSetiap jenis aset memiliki karakteristik berbeda. Saham dapat mengalami perubahan harga yang besar, sedangkan obligasi memiliki risiko suku bunga dan gagal bayar. Reksa dana juga memiliki risiko sesuai aset yang dikelolanya.\n\nDiversifikasi berarti menyebarkan dana ke beberapa aset agar hasil tidak bergantung pada satu pilihan saja. Kenali tujuan, jangka waktu, dan risiko sebelum mengambil keputusan.'),
    Course(icon:Icons.business_center_outlined,category:'BISNIS',title:'Dasar arus kas usaha',body:'Bedakan laba dan arus kas untuk membaca kesehatan bisnis.',duration:'3 menit • Menengah',content:'Arus kas mencatat uang yang benar-benar masuk dan keluar dari bisnis. Contohnya, penjualan tunai menambah kas, sedangkan pembayaran sewa mengurangi kas.\n\nLaba tidak selalu sama dengan kas. Usaha bisa mencatat penjualan secara kredit dan memperoleh laba, tetapi uang dari pelanggan belum diterima. Sebaliknya, pembelian mesin mengurangi kas saat dibayar, tetapi mesin merupakan aset yang digunakan dalam jangka panjang.\n\nPantau arus kas secara rutin agar bisnis dapat membayar pemasok, gaji, dan biaya operasional tepat waktu.'),
    Course(icon:Icons.public,category:'EKONOMI',title:'Memahami inflasi',body:'Kenali dampak perubahan harga terhadap daya beli.',duration:'2 menit • Pemula',content:'Inflasi adalah kenaikan harga barang dan jasa secara umum dalam suatu periode. Ketika inflasi terjadi, jumlah uang yang sama dapat membeli lebih sedikit barang dibandingkan sebelumnya.\n\nBagi rumah tangga, inflasi dapat meningkatkan biaya kebutuhan sehari-hari. Bagi perusahaan, inflasi dapat menaikkan biaya bahan baku, energi, transportasi, dan upah.\n\nPengusaha dapat memantau perubahan biaya, mengevaluasi pemasok, dan menyusun anggaran secara berkala. Kenaikan harga jual perlu dipertimbangkan dengan hati-hati agar tetap sesuai dengan kondisi pelanggan dan pasar.'),
  ]));
}
class Course extends StatelessWidget {
  final IconData icon;final String category,title,body,duration,content;
  const Course({super.key,required this.icon,required this.category,required this.title,required this.body,required this.duration,required this.content});
  @override Widget build(BuildContext context)=>Card(child:InkWell(
    borderRadius:BorderRadius.circular(18),
    onTap:()=>showModalBottomSheet<void>(context:context,isScrollControlled:true,showDragHandle:true,builder:(sheetContext)=>SafeArea(child:Padding(
      padding:EdgeInsets.fromLTRB(22,8,22,MediaQuery.viewInsetsOf(sheetContext).bottom+24),
      child:SingleChildScrollView(child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisSize:MainAxisSize.min,children:[
        Text(category,style:const TextStyle(color:mint,fontSize:10,fontWeight:FontWeight.bold,letterSpacing:1)),
        const SizedBox(height:9),Text(title,style:const TextStyle(fontSize:22,fontWeight:FontWeight.w800)),
        const SizedBox(height:18),Text(content,style:TextStyle(fontSize:15,height:1.65,color:Theme.of(sheetContext).colorScheme.onSurface)),
        const SizedBox(height:20),Align(alignment:Alignment.centerRight,child:TextButton(onPressed:()=>Navigator.pop(sheetContext),child:const Text('Tutup'))),
      ])),
    ))),
    child:Padding(padding:const EdgeInsets.all(15),child:Row(children:[
      CircleAvatar(backgroundColor:const Color(0x2242D6A0),child:Icon(icon,color:mint)),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(category,style:const TextStyle(color:mint,fontSize:9,fontWeight:FontWeight.bold,letterSpacing:1)),Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),Text(body,style:const TextStyle(fontSize:11,color:Colors.grey)),Text(duration,style:const TextStyle(fontSize:10,color:Colors.grey)),
      ])),const Icon(Icons.menu_book_outlined,color:mint),
    ])),
  ));
}

class ProfilePage extends StatelessWidget {
  final bool dark;final String language;final VoidCallback onTheme;final ValueChanged<String> onLanguage;
  const ProfilePage({super.key,required this.dark,required this.language,required this.onTheme,required this.onLanguage});
  @override Widget build(BuildContext context)=>Frame(title:tr('Profil & Pengaturan'),subtitle:tr('Atur pengalaman penggunaan MERCIVA.'),child:Column(children:[
    const Card(child:ListTile(leading:CircleAvatar(backgroundColor:Color(0x2242D6A0),child:Icon(Icons.person_outline,color:mint)),title:Text('Pengguna MERCIVA',style:TextStyle(fontWeight:FontWeight.bold)),subtitle:Text('Personal workspace'),trailing:Chip(label:Text('DEMO')))),
    Card(child:Column(children:[
      SwitchListTile(value:dark,onChanged:(_)=>onTheme(),secondary:const Icon(Icons.dark_mode_outlined),title:const Text('Mode gelap'),subtitle:const Text('Sesuaikan tampilan aplikasi')),
      const Divider(height:1),
      ListTile(leading:const Icon(Icons.language),title:const Text('Bahasa'),subtitle:Text(tr(language)),trailing:DropdownButton<String>(value:language,underline:const SizedBox(),items:const ['Indonesia','English','中文','日本語','한국어','Deutsch','Français'].map((v)=>DropdownMenuItem(value:v,child:Text(tr(v)))).toList(),onChanged:(v){if(v!=null)onLanguage(v);})),
      const Divider(height:1),const ListTile(leading:Icon(Icons.security_outlined),title:Text('Keamanan & privasi'),subtitle:Text('Pengaturan keamanan (demo)')),
      const ListTile(leading:Icon(Icons.help_outline),title:Text('Pusat bantuan'),subtitle:Text('Panduan penggunaan MERCIVA')),
      const ListTile(leading:Icon(Icons.info_outline),title:Text('Tentang MERCIVA'),subtitle:Text('Financial Intelligence Platform')),
    ])),const Disclaimer(),
  ]));
}
class Disclaimer extends StatelessWidget {
  const Disclaimer({super.key});
  @override Widget build(BuildContext context)=>const Padding(padding:EdgeInsets.symmetric(vertical:16),child:Text('Catatan: angka dan grafik pada versi ini adalah data simulasi, bukan data pasar real-time atau rekomendasi investasi.',style:TextStyle(fontSize:10,color:Colors.grey,height:1.5)));
}
