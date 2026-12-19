import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'academy_content.dart';

String activeLanguage = 'Indonesia';
String tr(String s) { final v = _translations[s]; if (v == null || activeLanguage == 'Indonesia') return s; const langs = ['English','中文','日本語','한국어','Deutsch','Français']; final i = langs.indexOf(activeLanguage); return i < 0 ? s : (v[i] ?? s); }
const Map<String, List<String>> _translations = {"Business Overview":["Business Overview","商业概览","ビジネス概要","비즈니스 개요","Geschäftsübersicht","Aperçu de l’entreprise"],"Monitor your business performance at a glance.":["Monitor your business performance at a glance.","一目了然地掌握业务表现。","ビジネスの状況をひと目で把握できます。","비즈니스 성과를 한눈에 확인하세요.","Behalten Sie Ihre Geschäftsleistung auf einen Blick im Blick.","Suivez les performances de votre entreprise en un coup d’œil."],"Good":["Good","良好","良好","양호","Gut","Bon"],"Needs monitoring":["Needs monitoring","需要关注","要注意","모니터링 필요","Muss überwacht werden","À surveiller"],"Perlu ditinjau":["Review required","需要检查","要確認","검토 필요","Überprüfung erforderlich","Vérification requise"],"A demo indicator based on cash position and operating margin.":["A demo indicator based on cash position and operating margin.","基于现金状况和营业利润率的演示指标。","現金状況と営業利益率に基づくデモ指標です。","현금 상태와 영업이익률을 기반으로 한 데모 지표입니다.","Ein Demoindikator auf Basis von Liquidität und operativer Marge.","Un indicateur de démonstration basé sur la trésorerie et la marge opérationnelle."],"Beranda":["Home","首页","ホーム","홈","Startseite","Accueil"],"Keuangan & Transaksi":["Finance & Transactions","财务与交易","財務・取引","재무 및 거래","Finanzen & Transaktionen","Finances et transactions"],"Market Intelligence":["Market Intelligence","市场情报","マーケット情報","시장 인텔리전스","Marktinformationen","Intelligence de marché"],"Portfolio":["Portfolio","投资组合","ポートフォリオ","포트폴리오","Portfolio","Portefeuille"],"MERCIVA AI":["MERCIVA AI","MERCIVA AI","MERCIVA AI","MERCIVA AI","MERCIVA AI","MERCIVA AI"],"Kesehatan Bisnis":["Business Health","企业健康","ビジネス健全性","비즈니스 건전성","Unternehmensgesundheit","Santé de l’entreprise"],"Simulasi Keputusan":["Decision Simulator","决策模拟","意思決定シミュレーター","의사결정 시뮬레이터","Entscheidungssimulation","Simulateur de décision"],"Academy":["Academy","学院","アカデミー","아카데미","Akademie","Académie"],"Profil & Pengaturan":["Profile & Settings","个人资料与设置","プロフィールと設定","프로필 및 설정","Profil & Einstellungen","Profil et paramètres"],"WORKSPACE":["WORKSPACE","工作区","ワークスペース","워크스페이스","ARBEITSBEREICH","ESPACE DE TRAVAIL"],"Demo workspace • Data simulasi":["Demo workspace • Simulated data","演示工作区 • 模拟数据","デモワークスペース • シミュレーションデータ","데모 워크스페이스 • 시뮬레이션 데이터","Demo-Arbeitsbereich • Simulationsdaten","Espace démo • Données simulées"],"Notifikasi":["Notifications","通知","通知","알림","Benachrichtigungen","Notifications"],"Belum ada notifikasi baru.":["No new notifications.","暂无新通知。","新しい通知はありません。","새 알림이 없습니다.","Keine neuen Benachrichtigungen.","Aucune nouvelle notification."],"Tutup":["Close","关闭","閉じる","닫기","Schließen","Fermer"],"Selamat datang di MERCIVA":["Welcome to MERCIVA","欢迎使用 MERCIVA","MERCIVAへようこそ","MERCIVA에 오신 것을 환영합니다","Willkommen bei MERCIVA","Bienvenue sur MERCIVA"],"Ringkasan keuangan Anda dalam satu tempat.":["Your financial overview in one place.","一站式财务概览。","財務情報を一か所で確認できます。","한곳에서 확인하는 재무 요약입니다.","Ihre Finanzübersicht an einem Ort.","Votre aperçu financier en un seul endroit."],"TOTAL NET WORTH":["TOTAL NET WORTH","总净资产","純資産合計","총 순자산","GESAMTVERMÖGEN","PATRIMOINE NET TOTAL"],"Pemasukan":["Income","收入","収入","수입","Einnahmen","Revenus"],"Pengeluaran":["Expenses","支出","支出","지출","Ausgaben","Dépenses"],"Laba bersih":["Net profit","净利润","純利益","순이익","Nettogewinn","Bénéfice net"],"Total pendapatan demo":["Total demo income","演示总收入","デモ総収入","데모 총수입","Demo-Gesamteinnahmen","Revenus totaux de démo"],"Total pengeluaran demo":["Total demo expenses","演示总支出","デモ総支出","데모 총지출","Demo-Gesamtausgaben","Dépenses totales de démo"],"Pendapatan dikurangi biaya":["Income minus expenses","收入减去支出","収入から費用を差し引いた額","수입에서 비용을 뺀 금액","Einnahmen abzüglich Ausgaben","Revenus moins dépenses"],"Ringkasan arus kas":["Cash flow summary","现金流摘要","キャッシュフロー概要","현금 흐름 요약","Cashflow-Übersicht","Résumé des flux de trésorerie"],"Jelajahi MERCIVA":["Explore MERCIVA","探索 MERCIVA","MERCIVAを探索","MERCIVA 둘러보기","MERCIVA entdecken","Explorer MERCIVA"],"Tren dan indikator pasar":["Market trends and indicators","市场趋势与指标","市場動向と指標","시장 동향 및 지표","Markttrends und Indikatoren","Tendances et indicateurs du marché"],"Pantau aset Anda":["Monitor your assets","监控您的资产","資産を管理","자산 모니터링","Überwachen Sie Ihre Vermögenswerte","Suivez vos actifs"],"Asisten finansial":["Financial assistant","财务助手","金融アシスタント","금융 어시스턴트","Finanzassistent","Assistant financier"],"Analisis usaha":["Business analysis","业务分析","事業分析","사업 분석","Geschäftsanalyse","Analyse d’entreprise"],"Uji skenario":["Test scenarios","测试方案","シナリオを試す","시나리오 테스트","Szenarien testen","Tester des scénarios"],"Belajar keuangan":["Learn finance","学习金融","金融を学ぶ","금융 배우기","Finanzen lernen","Apprendre la finance"],"Gunakan saldo virtual untuk menjalankan bisnis simulasi.":["Use virtual funds to run a simulated business.","使用虚拟资金运营模拟业务。","仮想資金でビジネスをシミュレーションします。","가상 자금으로 비즈니스를 시뮬레이션하세요.","Nutzen Sie virtuelles Guthaben für ein simuliertes Unternehmen.","Utilisez un solde virtuel pour gérer une entreprise simulée."],"Catat transaksi":["Record transaction","记录交易","取引を記録","거래 기록","Transaktion erfassen","Enregistrer une transaction"],"Nama transaksi":["Transaction name","交易名称","取引名","거래명","Transaktionsname","Nom de la transaction"],"Nominal (Rp)":["Amount (Rp)","金额 (Rp)","金額 (Rp)","금액 (Rp)","Betrag (Rp)","Montant (Rp)"],"Kategori":["Category","类别","カテゴリー","카테고리","Kategorie","Catégorie"],"Catatan (opsional)":["Note (optional)","备注（可选）","メモ（任意）","메모 (선택)","Notiz (optional)","Note (facultative)"],"Batal":["Cancel","取消","キャンセル","취소","Abbrechen","Annuler"],"Simpan":["Save","保存","保存","저장","Speichern","Enregistrer"],"Isi nama dan nominal yang valid.":["Enter a valid name and amount.","请输入有效的名称和金额。","有効な名前と金額を入力してください。","유효한 이름과 금액을 입력하세요.","Geben Sie einen gültigen Namen und Betrag ein.","Saisissez un nom et un montant valides."],"Saldo demo tidak mencukupi.":["Insufficient demo balance.","演示余额不足。","デモ残高が不足しています。","데모 잔액이 부족합니다.","Demo-Guthaben reicht nicht aus.","Solde démo insuffisant."],"MODE DEMO • UANG VIRTUAL":["DEMO MODE • VIRTUAL MONEY","演示模式 • 虚拟资金","デモモード • 仮想資金","데모 모드 • 가상 자금","DEMOMODUS • VIRTUELLES GELD","MODE DÉMO • ARGENT VIRTUEL"],"Saldo tersedia":["Available balance","可用余额","利用可能残高","사용 가능 잔액","Verfügbares Guthaben","Solde disponible"],"Modal awal":["Opening capital","初始资金","初期資金","초기 자본","Anfangskapital","Capital initial"],"Tambah transaksi":["Add transaction","添加交易","取引を追加","거래 추가","Transaktion hinzufügen","Ajouter une transaction"],"Riwayat transaksi":["Transaction history","交易记录","取引履歴","거래 내역","Transaktionsverlauf","Historique des transactions"],"Reset simulasi?":["Reset simulation?","重置模拟？","シミュレーションをリセットしますか？","시뮬레이션을 초기화할까요?","Simulation zurücksetzen?","Réinitialiser la simulation ?"],"Semua transaksi demo akan dihapus dan saldo kembali ke modal awal.":["All demo transactions will be deleted and the balance will return to the opening capital.","所有演示交易将被删除，余额将恢复为初始资金。","すべてのデモ取引が削除され、残高は初期資金に戻ります。","모든 데모 거래가 삭제되고 잔액이 초기 자본으로 돌아갑니다.","Alle Demo-Transaktionen werden gelöscht und das Guthaben wird auf das Anfangskapital zurückgesetzt.","Toutes les transactions de démo seront supprimées et le solde reviendra au capital initial."],"Belum ada transaksi. Coba catat pembelian atau penjualan pertama Anda.":["No transactions yet. Record your first purchase or sale.","暂无交易。试着记录您的第一笔采购或销售。","取引はまだありません。最初の購入または販売を記録してください。","아직 거래가 없습니다. 첫 구매 또는 판매를 기록해 보세요.","Noch keine Transaktionen. Erfassen Sie Ihren ersten Kauf oder Verkauf.","Aucune transaction. Enregistrez votre premier achat ou vente."],"Hapus":["Delete","删除","削除","삭제","Löschen","Supprimer"],"Mode gelap":["Dark mode","深色模式","ダークモード","다크 모드","Dunkelmodus","Mode sombre"],"Sesuaikan tampilan aplikasi":["Customize app appearance","自定义应用外观","アプリの表示を調整","앱 화면 설정","App-Darstellung anpassen","Personnaliser l’apparence de l’application"],"Bahasa":["Language","语言","言語","언어","Sprache","Langue"],"Keamanan & privasi":["Security & privacy","安全与隐私","セキュリティとプライバシー","보안 및 개인정보","Sicherheit & Datenschutz","Sécurité et confidentialité"],"Pengaturan keamanan (demo)":["Security settings (demo)","安全设置（演示）","セキュリティ設定（デモ）","보안 설정 (데모)","Sicherheitseinstellungen (Demo)","Paramètres de sécurité (démo)"],"Pusat bantuan":["Help center","帮助中心","ヘルプセンター","도움말 센터","Hilfezentrum","Centre d’aide"],"Panduan penggunaan MERCIVA":["MERCIVA user guide","MERCIVA 使用指南","MERCIVAの使い方","MERCIVA 사용 안내","MERCIVA-Benutzerhandbuch","Guide d’utilisation de MERCIVA"],"Tentang MERCIVA":["About MERCIVA","关于 MERCIVA","MERCIVAについて","MERCIVA 정보","Über MERCIVA","À propos de MERCIVA"],"Financial Intelligence Platform":["Financial Intelligence Platform","金融智能平台","金融インテリジェンスプラットフォーム","금융 인텔리전스 플랫폼","Plattform für Finanzintelligenz","Plateforme d’intelligence financière"],"Market overview":["Market overview","市场概览","市場概要","시장 개요","Marktübersicht","Aperçu du marché"],"Watchlist":["Watchlist","自选列表","ウォッチリスト","관심 목록","Beobachtungsliste","Liste de suivi"],"Asset allocation":["Asset allocation","资产配置","資産配分","자산 배분","Vermögensaufteilung","Allocation d’actifs"],"My assets":["My assets","我的资产","保有資産","내 자산","Meine Vermögenswerte","Mes actifs"],"Business Health Score":["Business Health Score","企业健康评分","ビジネス健全性スコア","비즈니스 건전성 점수","Unternehmensgesundheits-Score","Score de santé de l’entreprise"],"Baik":["Good","良好","良好","양호","Gut","Bon"],"Positif":["Positive","正向","プラス","긍정적","Positiv","Positif"],"Negatif":["Negative","负向","マイナス","부정적","Negativ","Négatif"],"Perlu dipantau":["Needs monitoring","需要关注","要注意","모니터링 필요","Muss überwacht werden","À surveiller"],"Insight dari transaksi demo":["Insights from demo transactions","演示交易洞察","デモ取引からの洞察","데모 거래 인사이트","Einblicke aus Demo-Transaktionen","Analyses des transactions de démo"],"Atur skenario bulanan":["Set monthly scenario","设置月度方案","月次シナリオを設定","월간 시나리오 설정","Monatliches Szenario festlegen","Définir un scénario mensuel"],"HASIL SIMULASI":["SIMULATION RESULT","模拟结果","シミュレーション結果","시뮬레이션 결과","SIMULATIONSERGEBNIS","RÉSULTAT DE LA SIMULATION"],"MERCIVA Assistant":["MERCIVA Assistant","MERCIVA 助手","MERCIVAアシスタント","MERCIVA 어시스턴트","MERCIVA-Assistent","Assistant MERCIVA"],"Contoh pertanyaan":["Suggested questions","示例问题","質問例","예시 질문","Beispielfragen","Exemples de questions"],"Cara membuat anggaran":["How to make a budget","如何制定预算","予算の立て方","예산 세우는 방법","So erstellen Sie ein Budget","Comment établir un budget"],"Apa itu arus kas?":["What is cash flow?","什么是现金流？","キャッシュフローとは？","현금 흐름이란?","Was ist Cashflow?","Qu’est-ce que le flux de trésorerie ?"],"Jelaskan diversifikasi":["Explain diversification","解释分散投资","分散投資を説明","분산투자 설명","Diversifikation erklären","Expliquer la diversification"],"Tanyakan tentang keuangan...":["Ask about finance...","询问财务问题...","金融について質問...","금융에 대해 질문...","Fragen Sie zur Finanzwelt...","Posez une question financière..."],"Modal tersedia":["Available capital","可用资金","利用可能な資金","사용 가능한 자본","Verfügbares Kapital","Capital disponible"],"Pendapatan":["Income","收入","収入","수입","Einnahmen","Revenus"],"Performa Bisnis":["Business Performance","业务表现","事業実績","비즈니스 성과","Geschäftsleistung","Performance de l’entreprise"],"Jenis usaha aktif":["Active business type","当前业务类型","現在の事業種別","활성 사업 유형","Aktive Geschäftsart","Type d’activité actif"],"Bisnis simulasi Anda":["Your simulated business","您的模拟业务","シミュレーション中の事業","시뮬레이션 비즈니스","Ihr simuliertes Unternehmen","Votre entreprise simulée"],"Menu Cepat":["Quick Actions","快捷操作","クイックメニュー","빠른 메뉴","Schnellzugriff","Actions rapides"],"Lihat Semua  ›":["View All  ›","查看全部  ›","すべて表示  ›","모두 보기  ›","Alle anzeigen  ›","Tout afficher  ›"],"Beli Stok":["Buy Inventory","采购库存","在庫を購入","재고 구매","Lager kaufen","Acheter du stock"],"Produksi":["Production","生产","生産","생산","Produktion","Production"],"Jual Produk":["Sell Product","销售产品","商品を販売","제품 판매","Produkt verkaufen","Vendre un produit"],"Keuangan":["Finance","财务","財務","재무","Finanzen","Finances"],"Gaji":["Payroll","工资","給与","급여","Gehaltsabrechnung","Paie"],"Pemasaran":["Marketing","营销","マーケティング","마케팅","Marketing","Marketing"],"Ekspansi":["Expansion","扩张","事業拡大","확장","Expansion","Expansion"],"Laporan":["Reports","报告","レポート","보고서","Berichte","Rapports"],"Home":["Home","首页","ホーム","홈","Startseite","Accueil"],"Transaksi":["Transactions","交易","取引","거래","Transaktionen","Transactions"],"Market":["Market","市场","市場","시장","Markt","Marché"],"AI":["AI","人工智能","AI","AI","KI","IA"],"Lainnya":["More","更多","その他","더 보기","Mehr","Plus"],"Indeks Saham":["Stock Index","股票指数","株価指数","주가지수","Aktienindex","Indice boursier"],"Emas":["Gold","黄金","金","금","Gold","Or"],"Nilai Tukar":["Exchange Rate","汇率","為替レート","환율","Wechselkurs","Taux de change"],"Pengguna MERCIVA":["MERCIVA user","MERCIVA 用户","MERCIVAユーザー","MERCIVA 사용자","MERCIVA-Nutzer","Utilisateur MERCIVA"],"Personal workspace":["Personal workspace","个人工作区","個人ワークスペース","개인 워크스페이스","Persönlicher Arbeitsbereich","Espace de travail personnel"],"Materi singkat untuk membangun pemahaman finansial.":["Learning resources to build financial knowledge.","帮助建立金融知识的学习资料。","金融知識を深めるための学習コンテンツ。","금융 지식을 쌓기 위한 학습 자료입니다.","Lerninhalte zum Aufbau von Finanzwissen.","Ressources pour développer vos connaissances financières."],"Catatan: angka dan grafik pada versi ini adalah data simulasi, bukan data pasar real-time atau rekomendasi investasi.":["Note: figures and charts in this version are simulated, not real-time market data or investment recommendations.","注意：本版本中的数字和图表均为模拟数据，并非实时市场数据或投资建议。","注：このバージョンの数値とグラフはシミュレーションであり、リアルタイム市場データや投資助言ではありません。","참고: 이 버전의 수치와 차트는 시뮬레이션 데이터이며 실시간 시장 데이터나 투자 권고가 아닙니다.","Hinweis: Zahlen und Diagramme in dieser Version sind Simulationen, keine Echtzeitmarktdaten oder Anlageempfehlungen.","Remarque : les chiffres et graphiques de cette version sont simulés, et non des données de marché en temps réel ou des recommandations d’investissement."],"Perpustakaan pembelajaran bisnis, keuangan, dan ekonomi.":["A learning library for business, finance and economics.","商业、金融与经济学习资料库。","ビジネス・金融・経済の学習ライブラリ。","비즈니스·금융·경제 학습 라이브러리입니다.","Eine Lernbibliothek für Wirtschaft, Finanzen und Ökonomie.","Une bibliothèque d’apprentissage en affaires, finance et économie."],"12 bidang pembelajaran":["12 learning areas","12个学习领域","12の学習分野","12개 학습 분야","12 Lernbereiche","12 domaines d’apprentissage"],"48 materi terstruktur untuk belajar bertahap.":["48 structured lessons for step-by-step learning.","48个结构化课程，循序渐进地学习。","段階的に学べる48の体系的な教材。","단계별 학습을 위한 48개의 체계적인 강의입니다.","48 strukturierte Lektionen für schrittweises Lernen.","48 leçons structurées pour apprendre progressivement."],"materi":["lessons","课程","教材","강의","Lektionen","leçons"],"Pemula":["Beginner","初级","初級","초급","Anfänger","Débutant"],"Menengah":["Intermediate","中级","中級","중급","Mittelstufe","Intermédiaire"],"Reset":["Reset","重置","リセット","초기화","Zurücksetzen","Réinitialiser"],"Selamat datang,":["Welcome,","欢迎，","ようこそ、","환영합니다,","Willkommen,","Bienvenue,"],"Pengusaha! 👑":["Entrepreneur! 👑","企业家！👑","起業家！👑","기업가! 👑","Unternehmer! 👑","Entrepreneur ! 👑"],"Terus kembangkan bisnismu menuju kesuksesan!":["Keep growing your business toward success!","继续发展您的业务，迈向成功！","ビジネスを成長させ、成功へ進みましょう！","사업을 계속 성장시켜 성공으로 나아가세요!","Entwickeln Sie Ihr Unternehmen weiter zum Erfolg!","Continuez à développer votre entreprise vers le succès !"],"JENIS USAHA AKTIF":["ACTIVE BUSINESS TYPE","当前业务类型","現在の事業種別","활성 사업 유형","AKTIVE GESCHÄFTSART","TYPE D’ACTIVITÉ ACTIF"],"Data simulasi • Belum terhubung ke layanan keuangan nyata":["Simulated data • Not connected to real financial services","模拟数据 • 尚未连接真实金融服务","シミュレーションデータ • 実際の金融サービスには未接続","시뮬레이션 데이터 • 실제 금융 서비스에 연결되지 않음","Simulationsdaten • Nicht mit echten Finanzdiensten verbunden","Données simulées • Non connectées aux services financiers réels"],"Indeks pasar • ilustrasi":["Market index • illustration","市场指数 • 示意","市場指数 • イメージ","시장 지수 • 예시","Marktindex • Illustration","Indice de marché • illustration"],"Grafik ilustratif berdasarkan pergerakan pasar terbaru, bukan data real-time.":["Illustrative chart based on recent market movements, not real-time data.","根据近期市场走势绘制的示意图，并非实时数据。","最近の市場動向に基づく参考グラフであり、リアルタイムデータではありません。","최근 시장 움직임을 바탕으로 한 예시 차트이며 실시간 데이터가 아닙니다.","Illustratives Diagramm auf Grundlage jüngster Marktbewegungen, keine Echtzeitdaten.","Graphique illustratif basé sur les récents mouvements du marché, et non sur des données en temps réel."],"TOTAL ASET BERSIH (DEMO)":["TOTAL NET ASSETS (DEMO)","净资产总额（演示）","純資産合計（デモ）","총 순자산 (데모)","GESAMTNETTOVERMÖGEN (DEMO)","ACTIF NET TOTAL (DÉMO)"],"Komposisi aset":["Asset composition","资产构成","資産構成","자산 구성","Vermögensstruktur","Composition des actifs"],"Arus kas mingguan":["Weekly cash flow","每周现金流","週間キャッシュフロー","주간 현금 흐름","Wöchentlicher Cashflow","Flux de trésorerie hebdomadaire"],"7 hari terakhir":["Last 7 days","过去7天","過去7日間","최근 7일","Letzte 7 Tage","7 derniers jours"],"Halo! Saya MERCIVA AI.":["Hello! I'm MERCIVA AI.","你好！我是 MERCIVA AI。","こんにちは！MERCIVA AIです。","안녕하세요! MERCIVA AI입니다.","Hallo! Ich bin MERCIVA AI.","Bonjour ! Je suis MERCIVA AI."],"Tanyakan hal seputar keuangan, anggaran, arus kas, dan pengelolaan bisnis Anda.":["Ask about finance, budgeting, cash flow and business management.","询问财务、预算、现金流和业务管理问题。","金融、予算、キャッシュフロー、事業管理について質問できます。","금융, 예산, 현금 흐름 및 비즈니스 관리에 대해 질문하세요.","Fragen Sie zu Finanzen, Budgetierung, Cashflow und Unternehmensführung.","Posez vos questions sur la finance, le budget, la trésorerie et la gestion d’entreprise."],"PROFIL USAHA":["BUSINESS PROFILE","业务资料","事業プロフィール","사업 프로필","UNTERNEHMENSPROFIL","PROFIL DE L’ENTREPRISE"],"Jenis usaha":["Business type","业务类型","事業種別","사업 유형","Geschäftsart","Type d’activité"],"Kelola aktivitas usaha":["Manage business activities","管理业务活动","事業活動を管理","사업 활동 관리","Geschäftsaktivitäten verwalten","Gérer les activités commerciales"],"Persediaan saat ini":["Current inventory","当前库存","現在の在庫","현재 재고","Aktueller Lagerbestand","Stock actuel"],"Ringkasan usaha":["Business summary","业务摘要","事業概要","사업 요약","Geschäftsübersicht","Résumé de l’activité"],"ASUMSI SKENARIO":["SCENARIO ASSUMPTIONS","情景假设","シナリオの前提","시나리오 가정","SZENARIOANNAHMEN","HYPOTHÈSES DU SCÉNARIO"],"HASIL PROYEKSI":["PROJECTED RESULTS","预测结果","予測結果","예상 결과","PROGNOSEERGEBNISSE","RÉSULTATS PRÉVISIONNELS"],"Ringkasan IHSG, emas, dan kurs berdasarkan acuan pasar terbaru.":["IHSG, gold and exchange-rate overview based on recent market references.","基于近期市场参考的印尼综合指数、黄金和汇率概览。","最近の市場参考値に基づく株価指数、金、為替の概要。","최근 시장 기준에 따른 주가지수, 금 및 환율 개요입니다.","Überblick über IHSG, Gold und Wechselkurse anhand aktueller Marktbezüge.","Aperçu de l’IHSG, de l’or et des taux de change selon les références récentes du marché."],"Ringkasan kas dan aset usaha berdasarkan transaksi demo.":["Cash and business asset overview based on demo transactions.","基于模拟交易的现金和企业资产概览。","デモ取引に基づく現金および事業資産の概要。","데모 거래를 기준으로 한 현금 및 사업 자산 개요입니다.","Überblick über Kasse und Unternehmenswerte auf Basis von Demo-Transaktionen.","Aperçu de la trésorerie et des actifs de l’entreprise selon les transactions de démonstration."],"Uji perubahan penjualan, biaya, dan rencana ekspansi berdasarkan transaksi demo.":["Test changes in sales, costs and expansion plans using demo transactions.","根据模拟交易测试销售、成本和扩张计划的变化。","デモ取引に基づいて売上、費用、拡張計画の変化を試算します。","데모 거래를 바탕으로 매출, 비용 및 확장 계획의 변화를 테스트합니다.","Testen Sie Änderungen bei Umsatz, Kosten und Expansionsplänen anhand von Demo-Transaktionen.","Testez les variations des ventes, des coûts et des plans d’expansion à partir des transactions de démonstration."],"Acuan data: penutupan/perkiraan pasar terakhir 18 Desember 2026. Angka ditampilkan sebagai ilustrasi historis, bukan kuotasi live.":["Reference: latest available close/estimate as of 18 December 2026. Figures are historical illustrations, not live quotes.","数据参考：截至2026年12月18日的最近收盘/估算值。数字仅为历史示意，并非实时行情。","データ基準：2026年12月18日時点の直近終値・推定値です。数値は過去の参考例であり、リアルタイムの相場ではありません。","데이터 기준: 2026년 12월 18일 기준 최근 종가/추정치입니다. 수치는 과거 예시이며 실시간 시세가 아닙니다.","Datenreferenz: letzter verfügbarer Schlusskurs/Schätzwert vom 18. Dezember 2026. Die Zahlen sind historische Illustrationen, keine Live-Kurse.","Référence : dernière clôture/estimation disponible au 18 décembre 2026. Les chiffres sont illustratifs et historiques, pas des cotations en direct."],"Atur pengalaman penggunaan MERCIVA.":["Customize your MERCIVA experience.","自定义您的 MERCIVA 使用体验。","MERCIVAの利用環境を設定します。","MERCIVA 사용 환경을 설정하세요.","Passen Sie Ihr MERCIVA-Erlebnis an.","Personnalisez votre expérience MERCIVA."],"Build. Manage. Grow.":["Build. Manage. Grow.","构建。管理。成长。","築く。管理する。成長する。","구축하고, 관리하고, 성장하세요.","Aufbauen. Verwalten. Wachsen.","Construire. Gérer. Grandir."],"TOTAL ASET":["TOTAL ASSETS","总资产","総資産","총자산","GESAMTVERMÖGEN","ACTIF TOTAL"],"CONTOH PERTANYAAN":["SUGGESTED QUESTIONS","示例问题","質問例","추천 질문","BEISPIELFRAGEN","EXEMPLES DE QUESTIONS"],"Modal awal dapat diubah sebelum transaksi pertama.":["Opening capital can be changed before the first transaction.","首次交易前可以更改初始资金。","初回取引前であれば初期資金を変更できます。","첫 거래 전에는 초기 자본을 변경할 수 있습니다.","Das Anfangskapital kann vor der ersten Transaktion geändert werden.","Le capital initial peut être modifié avant la première transaction."],"Estimasi hasil setelah perubahan asumsi dan anggaran ekspansi.":["Estimated result after changing assumptions and expansion budget.","调整假设和扩张预算后的估算结果。","前提条件と事業拡大予算を変更した後の推定結果です。","가정 및 확장 예산 변경 후 예상 결과입니다.","Geschätztes Ergebnis nach Änderung der Annahmen und des Expansionsbudgets.","Résultat estimé après modification des hypothèses et du budget d’expansion."],"Atur modal awal":["Set opening capital","设置初始资金","初期資金を設定","초기 자본 설정","Anfangskapital festlegen","Définir le capital initial"],"Financial companion • Demo":["Financial companion • Demo","财务助手 • 演示","金融アシスタント • デモ","금융 도우미 • 데모","Finanzbegleiter • Demo","Assistant financier • Démo"],"Nominal tidak valid atau saldo tidak cukup.":["Invalid amount or insufficient balance.","金额无效或余额不足。","金額が無効か、残高が不足しています。","금액이 유효하지 않거나 잔액이 부족합니다.","Ungültiger Betrag oder unzureichendes Guthaben.","Montant invalide ou solde insuffisant."],"Belum ada stok. Gunakan “Beli bahan / stok” untuk menambahkan barang.":["No inventory yet. Use “Buy materials / stock” to add items.","暂无库存。使用“购买材料/库存”添加商品。","在庫はまだありません。「材料・在庫を購入」から追加してください。","아직 재고가 없습니다. “자재/재고 구매”를 사용해 항목을 추가하세요.","Noch kein Lagerbestand. Verwenden Sie „Materialien / Lager kaufen“, um Artikel hinzuzufügen.","Aucun stock pour le moment. Utilisez « Acheter matériaux / stock » pour ajouter des articles."],"Nilai perkiraan: ":["Estimated value: ","估算价值：","推定価値：","예상 가치: ","Geschätzter Wert: ","Valeur estimée : "],"Aktif":["Active","启用","有効","활성","Aktiv","Actif"],"Pembelian bahan / stok":["Buy materials / stock","购买材料/库存","材料・在庫を購入","자재/재고 구매","Materialien / Lager kaufen","Acheter des matériaux / du stock"],"Nama barang / produk":["Item / product name","商品名称","商品・製品名","상품 / 제품명","Artikel- / Produktname","Nom de l’article / du produit"],"Jumlah unit":["Quantity","数量","数量","수량","Menge","Quantité"],"Total penjualan (Rp)":["Total sales (IDR)","销售总额（印尼盾）","売上合計（ルピア）","총 매출 (루피아)","Gesamtumsatz (IDR)","Ventes totales (IDR)"],"Total pembelian (Rp)":["Total purchase (IDR)","采购总额（印尼盾）","購入合計（ルピア）","총 구매액 (루피아)","Gesamteinkauf (IDR)","Achats totaux (IDR)"],"Pembayaran gaji":["Payroll payment","工资支付","給与支払い","급여 지급","Gehaltszahlung","Paiement des salaires"],"Biaya pemasaran":["Marketing expenses","营销费用","マーケティング費用","마케팅 비용","Marketingkosten","Dépenses marketing"],"Biaya operasional":["Operating expenses","运营费用","運営費","운영 비용","Betriebskosten","Dépenses d’exploitation"],"Pembelian aset / peralatan":["Asset / equipment purchase","资产/设备采购","資産・設備の購入","자산 / 장비 구매","Anschaffung von Vermögenswerten / Geräten","Achat d’actifs / d’équipements"],"Biaya ekspansi cabang":["Branch expansion costs","分店扩张成本","支店拡大費用","지점 확장 비용","Kosten der Filialerweiterung","Coûts d’expansion des succursales"],"Pendapatan lain":["Other income","其他收入","その他の収入","기타 수입","Sonstige Einnahmen","Autres revenus"],"Kas tersedia":["Available cash","可用现金","利用可能な現金","사용 가능 현금","Verfügbares Bargeld","Trésorerie disponible"],"Bisnis & Operasional":["Business & Operations","业务与运营","ビジネスと運営","비즈니스 및 운영","Geschäft & Betrieb","Entreprise et opérations"],"Pilih bidang usaha dan jalankan aktivitas bisnis dengan modal demo.":["Choose a business type and run business activities with demo capital.","选择业务类型并使用模拟资金开展业务活动。","事業種別を選択し、デモ資金で事業活動を行います。","사업 유형을 선택하고 데모 자본으로 비즈니스 활동을 진행하세요.","Wählen Sie eine Geschäftsart und führen Sie Aktivitäten mit Demo-Kapital durch.","Choisissez un type d’activité et gérez votre entreprise avec un capital de démonstration."],"Contoh: Beli bahan baku":["Example: Buy raw materials","例如：购买原材料","例：原材料を購入","예: 원자재 구매","Beispiel: Rohstoffe kaufen","Exemple : acheter des matières premières"],"Contoh: 250000":["Example: 250000","例如：250000","例：250000","예: 250000","Beispiel: 250000","Exemple : 250000"],"Sumber data":["Data source","数据来源","データソース","데이터 출처","Datenquelle","Source des données"],"Tanyakan sesuatu kepada MERCIVA...":["Ask MERCIVA something...","向 MERCIVA 提问...","MERCIVAに質問する...","MERCIVA에 질문하기...","Fragen Sie MERCIVA etwas...","Demandez quelque chose à MERCIVA..."],"Keterangan":["Description","说明","説明","설명","Beschreibung","Description"],"Catatan":["Note","备注","メモ","메모","Notiz","Note"],"Modal awal (Rp)":["Opening capital (IDR)","初始资金（印尼盾）","初期資金（ルピア）","초기 자본 (루피아)","Anfangskapital (IDR)","Capital initial (IDR)"],"Ubah modal awal":["Change opening capital","更改初始资金","初期資金を変更","초기 자본 변경","Anfangskapital ändern","Modifier le capital initial"],"Beli bahan / stok":["Buy materials / stock","购买材料/库存","材料・在庫を購入","자재/재고 구매","Materialien / Lager kaufen","Acheter des matériaux / du stock"],"Tambah persediaan":["Add inventory","添加库存","在庫を追加","재고 추가","Lagerbestand hinzufügen","Ajouter au stock"],"Penjualan":["Sales","销售","販売","판매","Verkäufe","Ventes"],"Kurangi stok, tambah kas":["Reduce stock, increase cash","减少库存，增加现金","在庫を減らし、現金を増やす","재고 감소, 현금 증가","Bestand reduzieren, Kasse erhöhen","Réduire le stock, augmenter la trésorerie"],"Biaya produksi":["Production costs","生产成本","製造コスト","생산 비용","Produktionskosten","Coûts de production"],"Bahan, tenaga, proses":["Materials, labor, process","材料、人工、流程","材料・労務・工程","자재, 인력, 공정","Material, Arbeit, Prozess","Matériaux, main-d’œuvre, processus"],"Gaji karyawan":["Employee salaries","员工工资","従業員給与","직원 급여","Mitarbeitergehälter","Salaires des employés"],"Pengeluaran SDM":["HR expenses","人力资源支出","人事費用","인사 비용","Personalkosten","Dépenses RH"],"Promosi dan iklan":["Promotion and advertising","促销与广告","販促と広告","프로모션 및 광고","Promotion und Werbung","Promotion et publicité"],"Operasional":["Operations","运营","運営","운영","Betrieb","Opérations"],"Sewa, listrik, logistik":["Rent, utilities, logistics","租金、水电、物流","賃料・光熱費・物流","임대료, 공과금, 물류","Miete, Versorgungsleistungen, Logistik","Loyer, services publics, logistique"],"Aset / peralatan":["Assets / equipment","资产/设备","資産・設備","자산 / 장비","Vermögenswerte / Ausrüstung","Actifs / équipements"],"Pembelian perlengkapan":["Equipment purchase","设备采购","備品購入","장비 구매","Ausrüstungskauf","Achat d’équipement"],"Ekspansi cabang":["Branch expansion","分店扩张","支店拡大","지점 확장","Filialerweiterung","Expansion des succursales"],"Renovasi dan pembukaan":["Renovation and opening","装修与开业","改装と開業","리모델링 및 개점","Renovierung und Eröffnung","Rénovation et ouverture"],"Pemasukan non-penjualan":["Non-sales income","非销售收入","売上以外の収入","매출 외 수입","Sonstige Einnahmen","Revenus hors ventes"],"Belum ada dasar transaksi":["No transaction data yet","暂无交易数据","取引データがまだありません","아직 거래 데이터가 없습니다","Noch keine Transaktionsdaten","Aucune donnée de transaction pour le moment"],"MERCIVA Academy":["MERCIVA Academy","MERCIVA学院","MERCIVAアカデミー","MERCIVA 아카데미","MERCIVA Akademie","Académie MERCIVA"],"Entrepreneurship & Business":["Entrepreneurship & Business","创业与商业","起業とビジネス","창업 및 비즈니스","Unternehmertum & Wirtschaft","Entrepreneuriat et affaires"],"Business Finance":["Business Finance","商业财务","ビジネスファイナンス","기업 재무","Unternehmensfinanzen","Finance d’entreprise"],"Management & Leadership":["Management & Leadership","管理与领导力","マネジメントとリーダーシップ","경영 및 리더십","Management & Führung","Gestion et leadership"],"Marketing & Branding":["Marketing & Branding","营销与品牌","マーケティングとブランディング","마케팅 및 브랜딩","Marketing & Markenbildung","Marketing et image de marque"],"Economics & Global Economy":["Economics & Global Economy","经济学与全球经济","経済学と世界経済","경제학 및 세계 경제","Volkswirtschaft & Weltwirtschaft","Économie et économie mondiale"],"International Trade":["International Trade","国际贸易","国際貿易","국제 무역","Internationaler Handel","Commerce international"],"Investment & Financial Markets":["Investment & Financial Markets","投资与金融市场","投資と金融市場","투자 및 금융 시장","Investitionen & Finanzmärkte","Investissement et marchés financiers"],"Banking & Fintech":["Banking & Fintech","银行与金融科技","銀行とフィンテック","은행 및 핀테크","Bankwesen & Fintech","Banque et fintech"],"Technology & Innovation":["Technology & Innovation","技术与创新","テクノロジーとイノベーション","기술 및 혁신","Technologie & Innovation","Technologie et innovation"],"Economic Policy & Regulation":["Economic Policy & Regulation","经济政策与监管","経済政策と規制","경제 정책 및 규제","Wirtschaftspolitik & Regulierung","Politique économique et réglementation"],"Business Analytics & Strategy":["Business Analytics & Strategy","商业分析与战略","ビジネス分析と戦略","비즈니스 분석 및 전략","Geschäftsanalytik & Strategie","Analyse commerciale et stratégie"],"Sustainable Business & ESG":["Sustainable Business & ESG","可持续商业与ESG","サステナブルビジネスとESG","지속가능한 비즈니스 및 ESG","Nachhaltiges Wirtschaften & ESG","Entreprise durable et ESG"]};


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
String formatThousands(num value) {
  final negative = value < 0;
  final digits = value.abs().round().toString();
  final grouped = digits.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => '.',
  );
  return negative ? '-$grouped' : grouped;
}

String rupiah(double n) => 'Rp ${formatThousands(n)}';

class ThousandsSeparatorInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final raw = newValue.text.replaceAll('.', '');
    if (raw.isEmpty) return newValue.copyWith(text: '');
    final parts = raw.split(',');
    if (parts.length > 2) return oldValue;
    final digits = parts.first.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return oldValue;
    final grouped = formatThousands(int.tryParse(digits) ?? 0);
    final decimals = parts.length == 2
        ? ',${parts[1].replaceAll(RegExp(r'[^0-9]'), '')}'
        : '';
    final formatted = grouped + decimals;
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
      composing: TextRange.empty,
    );
  }
}


const mint = Color(0xFFD6AD70); // Champagne gold
const darkBg = Color(0xFF080808); // Deep black
const darkCard = Color(0xFF151515);
const ivory = Color(0xFFF2EEE7);
const slateBlue = Color(0xFF68738C);


class MercivaLogoMark extends StatelessWidget {
  final double size;
  const MercivaLogoMark({super.key, this.size = 40});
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
  @override void initState() { super.initState(); _restorePreferences(); }
  Future<void> _restorePreferences() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      dark = prefs.getBool('merciva_dark_mode') ?? true;
      language = prefs.getString('merciva_language') ?? 'Indonesia';
      activeLanguage = language;
    });
  }
  Future<void> _toggleTheme() async {
    setState(() => dark = !dark);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('merciva_dark_mode', dark);
  }
  Future<void> _changeLanguage(String value) async {
    setState(() { language = value; activeLanguage = value; });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('merciva_language', value);
  }
  @override Widget build(BuildContext context) => MaterialApp(
    title: 'MERCIVA', debugShowCheckedModeBanner: false,
    themeMode: dark ? ThemeMode.dark : ThemeMode.light,
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: mint, brightness: Brightness.light), scaffoldBackgroundColor: const Color(0xFFF4F5F8), cardTheme: const CardThemeData(color: Colors.white, elevation: 0, margin: EdgeInsets.symmetric(vertical: 6), shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(18)), side: BorderSide(color: Color(0xFFCBD2DF)))), appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFF4F5F8), foregroundColor: Color(0xFF182033))),
    darkTheme: ThemeData(useMaterial3: true, colorScheme: const ColorScheme.dark(primary: mint, secondary: Color(0xFFC9CDD6), surface: darkCard), scaffoldBackgroundColor: darkBg, cardTheme: const CardThemeData(color: darkCard, elevation: 0, margin: EdgeInsets.symmetric(vertical: 6), shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(18)), side: BorderSide(color: Color(0x5568738C)))), appBarTheme: const AppBarTheme(backgroundColor: darkBg, foregroundColor: Colors.white)),
    home: MercivaSplash(child: FinvoraShell(dark: dark, language: language, onTheme: _toggleTheme, onLanguage: _changeLanguage)),
  );
}

const navNames = ['Beranda','Bisnis & Operasional','Keuangan & Transaksi','Portfolio','Market Intelligence','MERCIVA AI','Simulasi Keputusan','Academy','Profil & Pengaturan'];
const navIcons = [Icons.grid_view_rounded,Icons.storefront_outlined,Icons.receipt_long,Icons.account_balance_wallet_outlined,Icons.query_stats_rounded,Icons.auto_awesome,Icons.tune_rounded,Icons.school_outlined,Icons.person_outline_rounded];

class MercivaSplash extends StatefulWidget {
  final Widget child;
  const MercivaSplash({super.key, required this.child});
  @override State<MercivaSplash> createState() => _MercivaSplashState();
}
class _MercivaSplashState extends State<MercivaSplash> {
  bool showChild = false;
  @override void initState() {
    super.initState();
    Future<void>.delayed(const Duration(milliseconds: 1100), () {
      if (mounted) setState(() => showChild = true);
    });
  }
  @override Widget build(BuildContext context) {
    if (showChild) return widget.child;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final bg = dark ? const Color(0xFF05070D) : const Color(0xFFF4F5F8);
    final ink = dark ? const Color(0xFFF2EEE7) : const Color(0xFF172033);
    return Scaffold(
      backgroundColor: bg,
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          MercivaLogoMark(size: 112),
          const SizedBox(height: 14),
          Text('M E R C I V A', textAlign: TextAlign.center,
            style: TextStyle(color: ink, fontSize: 17, fontWeight: FontWeight.w700, letterSpacing: 3.2)),
        ]),
      ),
    );
  }
}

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
        const MercivaLogoMark(size:34),
        const SizedBox(width:10),const Text('MERCIVA',style:TextStyle(fontWeight:FontWeight.w900,letterSpacing:2)),
        const SizedBox(width:8),Text(tr('• Financial Intelligence'),style:TextStyle(fontSize:11,color:Theme.of(context).colorScheme.onSurface.withOpacity(.55))),
      ]),actions:[IconButton(onPressed:()=>showDialog(context:context,builder:(c)=>AlertDialog(title:Text(tr('Notifikasi')),content:Text(tr('Belum ada notifikasi baru.')),actions:[TextButton(onPressed:()=>Navigator.pop(c),child:Text(tr('Tutup')))])),icon:const Icon(Icons.notifications_none_rounded)),const SizedBox(width:8)]) : null,
      body:Row(children:[
        if(wide) Container(
          width:248,
          decoration:BoxDecoration(
            gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:widget.dark?[const Color(0xFF101010),const Color(0xFF080808)]:[const Color(0xFFF8FAFD),const Color(0xFFE9EEF6)]),
            border:Border(right:BorderSide(color:widget.dark?const Color(0xFF303030):const Color(0xFFCFD7E4))),
          ),
          child:Column(children:[
            Padding(padding:const EdgeInsets.fromLTRB(18,20,18,18),child:Row(children:[
              const MercivaLogoMark(size:39),const SizedBox(width:10),
              Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                const Text('MERCIVA',style:TextStyle(fontSize:17,fontWeight:FontWeight.w900,letterSpacing:1.4)),
                Text(tr('Financial Intelligence Platform'),style:const TextStyle(fontSize:8,color:Color(0xFF9AA8BE))),
              ])),
              Container(width:7,height:7,decoration:const BoxDecoration(color:Color(0xFF35C98A),shape:BoxShape.circle)),
            ])),
            Padding(padding:const EdgeInsets.fromLTRB(18,2,18,10),child:Row(children:[
              Text(tr('WORKSPACE'),style:const TextStyle(fontSize:9,letterSpacing:1.7,color:Color(0xFF9AA8BE),fontWeight:FontWeight.w800)),
              const Spacer(),Text('01 / 09',style:const TextStyle(fontSize:9,color:Color(0xFFD6AD70),fontWeight:FontWeight.bold)),
            ])),
            Expanded(child:ListView(
              padding:const EdgeInsets.symmetric(horizontal:11,vertical:3),
              children:List.generate(navNames.length,(i)=>Padding(
                padding:const EdgeInsets.only(bottom:5),
                child:Material(
                  color:selected==i?(widget.dark?const Color(0xFF29231A):const Color(0xFFDCE6F3)):Colors.transparent,
                  borderRadius:BorderRadius.circular(13),
                  child:InkWell(
                    borderRadius:BorderRadius.circular(13),
                    onTap:()=>go(i),
                    child:Container(
                      padding:const EdgeInsets.symmetric(horizontal:12,vertical:12),
                      decoration:BoxDecoration(borderRadius:BorderRadius.circular(13),border:Border.all(color:selected==i?const Color(0x66D6AD70):Colors.transparent)),
                      child:Row(children:[
                        Container(width:31,height:31,decoration:BoxDecoration(color:selected==i?const Color(0x22D6AD70):Colors.white.withOpacity(widget.dark ? .045 : .55),borderRadius:BorderRadius.circular(10)),child:Icon(navIcons[i],size:17,color:selected==i?const Color(0xFFD6AD70):(widget.dark?const Color(0xFF9AA8BE):const Color(0xFF64738A)))),
                        const SizedBox(width:11),
                        Expanded(child:Text(tr(navNames[i]),style:TextStyle(fontSize:11,fontWeight:selected==i?FontWeight.w800:FontWeight.w600,color:selected==i?(widget.dark?Colors.white:const Color(0xFF172033)):null))),
                        if(selected==i)Container(width:4,height:19,decoration:BoxDecoration(color:const Color(0xFFD6AD70),borderRadius:BorderRadius.circular(5))),
                      ]),
                    ),
                  ),
                ),
              )),
            )),
            Padding(padding:const EdgeInsets.fromLTRB(12,8,12,15),child:Container(
              padding:const EdgeInsets.all(12),
              decoration:BoxDecoration(color:widget.dark?const Color(0xFF18243A):const Color(0xFFDCE5F0),borderRadius:BorderRadius.circular(14),border:Border.all(color:const Color(0x44D6AD70))),
              child:Row(children:[
                const Icon(Icons.shield_moon_outlined,color:Color(0xFFD6AD70),size:20),const SizedBox(width:8),
                Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                  Text(tr('Demo workspace • Data simulasi'),style:const TextStyle(fontSize:9,fontWeight:FontWeight.w700)),
                  Text(tr('LOCAL DEMO ENVIRONMENT'),style:const TextStyle(fontSize:7,color:Color(0xFF9AA8BE),letterSpacing:.7)),
                ])),
                const Icon(Icons.circle,color:Color(0xFF35C98A),size:7),
              ]),
            )),
          ]),
        ),
        Expanded(child:AnimatedSwitcher(duration:const Duration(milliseconds:200),child:KeyedSubtree(key:ValueKey(selected),child:pages[selected]))),
      ]),
      bottomNavigationBar: wide ? null : NavigationBar(
        indicatorColor: selected == 0 ? Colors.transparent : null,
        selectedIndex: selected == 1 ? 0 : selected == 2 ? 1 : selected == 0 ? 2 : selected == 3 ? 3 : 4,
        onDestinationSelected: (i) {
          if (i == 0) {
            go(1);
          } else if (i == 1) {
            go(2);
          } else if (i == 2) {
            go(0);
          } else if (i == 3) {
            go(3);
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
          NavigationDestination(icon: Icon(Icons.storefront_outlined), label: tr('Bisnis')),
          NavigationDestination(icon: Icon(Icons.receipt_long), label: tr('Transaksi')),
          NavigationDestination(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0x22D6AD70),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0x66D6AD70)),
              ),
              child: const Icon(Icons.home_rounded, size: 25, color: Color(0xFFD6AD70)),
            ),
            selectedIcon: Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: const Color(0xFFD6AD70),
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [BoxShadow(color: Color(0x44D6AD70), blurRadius: 12, spreadRadius: 1)],
              ),
              child: const Icon(Icons.home_rounded, size: 26, color: Color(0xFF111827)),
            ),
            label: tr('Home'),
          ),
          NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), label: tr('Portfolio')),
          NavigationDestination(icon: Icon(Icons.apps_rounded), label: tr('Lainnya')),
        ],
      ),
    );
  }
}

class Frame extends StatelessWidget {
  final String title,subtitle; final Widget child;
  const Frame({super.key,required this.title,required this.subtitle,required this.child});
  @override Widget build(BuildContext context){
    final dark=Theme.of(context).brightness==Brightness.dark;
    return Container(
      decoration:BoxDecoration(gradient:LinearGradient(begin:Alignment.topLeft,end:Alignment.bottomRight,colors:dark?[const Color(0xFF0B1222),const Color(0xFF10172D),const Color(0xFF0A0E1C)]:[const Color(0xFFF4F7FB),const Color(0xFFEEF2F8),const Color(0xFFE7ECF4)])),
      child:Stack(children:[
        Positioned(top:-90,right:-55,child:Container(width:250,height:250,decoration:BoxDecoration(shape:BoxShape.circle,gradient:RadialGradient(colors:[const Color(0x22D6AD70),Colors.transparent])))),
        SingleChildScrollView(padding:EdgeInsets.all(MediaQuery.sizeOf(context).width<600?17:28),child:Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:1200),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          Row(children:[
            Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Text(tr('MERCIVA WORKSPACE  /  FINANCIAL INTELLIGENCE'),style:const TextStyle(fontSize:9,letterSpacing:1.45,color:Color(0xFFD6AD70),fontWeight:FontWeight.w800)),
              const SizedBox(height:7),Text(title,style:const TextStyle(fontSize:25,fontWeight:FontWeight.w900,letterSpacing:-.45)),
              const SizedBox(height:5),Text(subtitle,style:TextStyle(color:Theme.of(context).colorScheme.onSurface.withOpacity(.62),fontSize:12)),
            ])),
            Container(padding:const EdgeInsets.symmetric(horizontal:10,vertical:7),decoration:BoxDecoration(color:dark?const Color(0xFF17283A):const Color(0xFFE0EAE8),borderRadius:BorderRadius.circular(20),border:Border.all(color:const Color(0x5535C98A))),child:Row(mainAxisSize:MainAxisSize.min,children:[
              const Icon(Icons.circle,color:Color(0xFF35C98A),size:7),const SizedBox(width:6),Text(tr('DEMO LIVE'),style:const TextStyle(fontSize:8,letterSpacing:.8,fontWeight:FontWeight.w800,color:Color(0xFF35C98A))),
            ])),
          ]),
          const SizedBox(height:22),child,
        ])))),
      ]),
    );
  }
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
      title:Text(tr('Catat transaksi')),
      content:SingleChildScrollView(child:Column(mainAxisSize:MainAxisSize.min,children:[
        SegmentedButton<bool>(segments:[ButtonSegment(value:false,label:Text(tr('Pengeluaran')),icon:Icon(Icons.north_east)),ButtonSegment(value:true,label:Text(tr('Pendapatan')),icon:Icon(Icons.south_west))],selected:{isIncome},onSelectionChanged:(v)=>setModal(() { isIncome=v.first; category=isIncome?'Penjualan':'Operasional'; })),
        const SizedBox(height:12),
        TextField(controller:titleCtrl,decoration:InputDecoration(labelText:tr('Nama transaksi'),hintText:tr('Contoh: Beli bahan baku'))),
        TextField(controller:amountCtrl,keyboardType:const TextInputType.numberWithOptions(decimal:true),inputFormatters:[ThousandsSeparatorInputFormatter()],decoration:InputDecoration(labelText:tr('Nominal (Rp)'),hintText:tr('Contoh: 250000'))),
        const SizedBox(height:8),
        DropdownButtonFormField<String>(value:category,decoration:InputDecoration(labelText:tr('Kategori')),items:(isIncome?['Penjualan','Jasa','Pendapatan lain']:['Persediaan','Produksi','Gaji','Operasional','Sewa','Transportasi','Pemasaran','Aset','Ekspansi','Lainnya']).map((v)=>DropdownMenuItem(value:v,child:Text(tr(v)))).toList(),onChanged:(v)=>setModal(()=>category=v??category)),
        TextField(controller:noteCtrl,decoration:InputDecoration(labelText:tr('Catatan (opsional)'))),
      ])),
      actions:[TextButton(onPressed:()=>Navigator.pop(dialogContext,false),child:Text(tr('Batal'))),FilledButton(onPressed:()=>Navigator.pop(dialogContext,true),child:Text(tr('Simpan')))],
    )));
    if(ok!=true)return;
    final title=titleCtrl.text.trim();
    final amount=double.tryParse(amountCtrl.text.replaceAll('.','').replaceAll(',','.').trim());
    if(title.isEmpty||amount==null||amount<=0){if(mounted)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(tr('Isi nama dan nominal yang valid.'))));return;}
    if(!isIncome&&amount>DemoLedger.instance.balance){if(mounted)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(tr('Saldo demo tidak mencukupi.'))));return;}
    DemoLedger.instance.add(DemoTransaction(id:DateTime.now().microsecondsSinceEpoch.toString(),title:title,category:category,amount:amount,isIncome:isIncome,date:DateTime.now(),note:noteCtrl.text.trim()));
  }
  @override Widget build(BuildContext context)=>AnimatedBuilder(animation:DemoLedger.instance,builder:(context,_) {
    final ledger=DemoLedger.instance;
    return Frame(title:tr('Keuangan & Transaksi'),subtitle:tr('Gunakan saldo virtual untuk menjalankan bisnis simulasi.'),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Card(child:Padding(padding:const EdgeInsets.all(17),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Row(children:[Icon(Icons.science_outlined,color:mint),SizedBox(width:8),Text(tr('MODE DEMO • UANG VIRTUAL'),style:TextStyle(color:mint,fontWeight:FontWeight.bold,fontSize:11))]),
        const SizedBox(height:12),Text(tr('Saldo tersedia'),style:TextStyle(color:Colors.grey,fontSize:12)),
        Text(rupiah(ledger.balance),style:const TextStyle(fontSize:27,fontWeight:FontWeight.w900)),
        const SizedBox(height:12),Row(children:[Expanded(child:Text(tr('Modal awal')+'\n'+rupiah(ledger.openingBalance),style:const TextStyle(fontSize:11))),Expanded(child:Text(tr('Pendapatan')+'\n'+rupiah(ledger.income),style:const TextStyle(color:Color(0xFF35C98A),fontSize:11))),Expanded(child:Text(tr('Pengeluaran')+'\n'+rupiah(ledger.expense),style:const TextStyle(color:Color(0xFFEF626C),fontSize:11)))]),
      ]))),
      const SizedBox(height:12),SizedBox(width:double.infinity,child:FilledButton.icon(onPressed:addTransaction,icon:const Icon(Icons.add),label:Text(tr('Tambah transaksi')))),
      const SizedBox(height:16),Row(children:[Expanded(child:Text(tr('Riwayat transaksi'),style:TextStyle(fontWeight:FontWeight.bold,fontSize:17))),TextButton.icon(onPressed:()=>showDialog(context:context,builder:(c)=>AlertDialog(title:Text(tr('Reset simulasi?')),content:const Text('Semua transaksi demo akan dihapus dan saldo kembali ke modal awal.'),actions:[TextButton(onPressed:()=>Navigator.pop(c),child:Text(tr('Batal'))),FilledButton(onPressed:(){DemoLedger.instance.reset();Navigator.pop(c);},child:Text(tr('Reset')))])),icon:const Icon(Icons.restart_alt),label:Text(tr('Reset')))]),
      if(ledger.transactions.isEmpty) Card(child:Padding(padding:EdgeInsets.all(22),child:Center(child:Text(tr('Belum ada transaksi. Coba catat pembelian atau penjualan pertama Anda.'),textAlign:TextAlign.center,style:TextStyle(color:Colors.grey)))))
      else ...ledger.transactions.map((t)=>Card(margin:const EdgeInsets.only(bottom:8),child:Padding(padding:const EdgeInsets.symmetric(horizontal:11,vertical:9),child:Row(children:[
CircleAvatar(radius:17,backgroundColor:(t.isIncome?const Color(0xFF35C98A):const Color(0xFFEF626C)).withOpacity(.14),child:Icon(t.isIncome?Icons.south_west:Icons.north_east,color:t.isIncome?const Color(0xFF35C98A):const Color(0xFFEF626C),size:17)),
const SizedBox(width:10),
Expanded(flex:5,child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisSize:MainAxisSize.min,children:[
Text(t.title,maxLines:1,overflow:TextOverflow.ellipsis,style:const TextStyle(fontWeight:FontWeight.w700,fontSize:12)),
const SizedBox(height:3),Text(t.category+' • '+t.date.day.toString()+'/'+t.date.month.toString(),maxLines:1,overflow:TextOverflow.ellipsis,style:const TextStyle(color:Colors.grey,fontSize:10)),
])),
const SizedBox(width:6),
Expanded(flex:3,child:Text((t.isIncome?'+ ':'− ')+rupiah(t.amount),maxLines:1,overflow:TextOverflow.ellipsis,textAlign:TextAlign.end,style:TextStyle(fontWeight:FontWeight.w800,fontSize:11,color:t.isIncome?mint:Colors.orange))),
if(t.category!='Persediaan' && t.category!='Penjualan') SizedBox(width:34,height:34,child:IconButton(padding:EdgeInsets.zero,tooltip:tr('Hapus'),onPressed:()=>DemoLedger.instance.remove(t.id),icon:const Icon(Icons.delete_outline,size:18))) else const SizedBox(width:8),
])))),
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
      final isDark=Theme.of(context).brightness==Brightness.dark;
      final primaryText=isDark?Colors.white:const Color(0xFF172033);
      final secondaryText=isDark?const Color(0xFFB9B4A9):const Color(0xFF586174);
      return Container(
        decoration:BoxDecoration(gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:isDark?[const Color(0xFF101010),const Color(0xFF171717),const Color(0xFF080808)]:[const Color(0xFFF7F8FC),const Color(0xFFF0F2F7),const Color(0xFFE8ECF4)])),
        child:Stack(children:[
          Positioned(top:0,left:0,right:0,height:compact?340:420,child:CustomPaint(painter:FinvoraSkylinePainter(dark:isDark))),
          SafeArea(bottom:false,child:SingleChildScrollView(
            padding:EdgeInsets.fromLTRB(compact?18:28,compact?8:22,compact?18:28,compact?14:28),
            child:Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:850),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              Row(children:[
                MercivaLogoMark(size:compact?40:48),const SizedBox(width:9),
                Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                  Text('MERCIVA',style:TextStyle(fontSize:compact?22:26,fontWeight:FontWeight.w900,letterSpacing:1.2,color:primaryText)),
                  Text(tr('Build. Manage. Grow.'),style:TextStyle(fontSize:10,color:secondaryText)),
                ])),
                _roundHeaderButton(context,Icons.notifications_none_rounded),
                const SizedBox(width:8),_roundHeaderButton(context,Icons.person_outline_rounded),
              ]),
              SizedBox(height:compact?22:30),
              Text(tr('Business Overview'),style:TextStyle(fontSize:compact?23:29,fontWeight:FontWeight.w900,color:primaryText,letterSpacing:-.4)),
              const SizedBox(height:5),
              Text(tr('Monitor your business performance at a glance.'),style:TextStyle(fontSize:compact?12:14,color:secondaryText)),
              SizedBox(height:compact?17:22),
              GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:2,mainAxisSpacing:10,crossAxisSpacing:10,childAspectRatio:compact?2.15:2.4,children:[
                _GlowMetric(icon:Icons.account_balance_wallet_rounded,title:tr('Modal tersedia'),value:rupiah(l.balance),iconColor:const Color(0xFFD6AD70),colors:[Color(0xFF242424),Color(0xFF111111)]),
                _GlowMetric(icon:Icons.trending_up_rounded,title:tr('Laba bersih'),value:rupiah(l.profit),iconColor:l.profit>=0?const Color(0xFF35C98A):const Color(0xFFEF626C),colors:[Color(0xFF242424),Color(0xFF111111)]),
                _GlowMetric(icon:Icons.bar_chart_rounded,title:tr('Pendapatan'),value:rupiah(l.income),iconColor:const Color(0xFF35C98A),colors:[Color(0xFF242424),Color(0xFF111111)]),
                _GlowMetric(icon:Icons.south_east_rounded,title:tr('Pengeluaran'),value:rupiah(l.expense),iconColor:const Color(0xFFEF626C),colors:[Color(0xFF242424),Color(0xFF111111)]),
              ]),
              SizedBox(height:compact?13:17),
              _DashboardPanel(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                Row(children:[const Icon(Icons.query_stats_rounded,color:Color(0xFFD6AD70),size:22),const SizedBox(width:8),Expanded(child:Text(tr('Performa Bisnis'),style:TextStyle(color:Colors.white,fontSize:16,fontWeight:FontWeight.w800))),_smallPill(context,'30 Hari')]),
                const SizedBox(height:10),SizedBox(height:compact?142:180,child:CustomPaint(painter:FinvoraDashboardChart(),child:const SizedBox.expand())),
                const SizedBox(height:4),const Row(mainAxisAlignment:MainAxisAlignment.center,children:[
                  _LegendDot(color:Color(0xFF35C98A),label:'Pendapatan'),SizedBox(width:18),_LegendDot(color:Color(0xFFD6AD70),label:'Laba'),
                ]),
              ])),
              SizedBox(height:compact?13:18),
              _BusinessHealthCard(ledger:l),
              SizedBox(height:compact?15:20),
              _DashboardPanel(child:Row(children:[
                Container(width:48,height:48,decoration:BoxDecoration(color:isDark?const Color(0xFF303B55):const Color(0xFFDCE2ED),borderRadius:BorderRadius.circular(14)),child:Icon(_businessTypeIcon(l.businessType),color:Colors.white,size:25)),
                const SizedBox(width:11),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
                  Text(tr('JENIS USAHA AKTIF'),style:TextStyle(color:Color(0xFFD6AD70),fontSize:9,fontWeight:FontWeight.bold,letterSpacing:.8)),
                  const SizedBox(height:4),Text(l.businessType,style:const TextStyle(color:Colors.white,fontWeight:FontWeight.w800,fontSize:14)),
                  Text(tr('Bisnis simulasi Anda'),style:TextStyle(color:Color(0xFFB9B4A9),fontSize:10)),
                ])),
                _smallPill(context,'Aktif',green:true),
              ])),
              SizedBox(height:compact?15:20),
              Row(children:[const Icon(Icons.bolt_rounded,color:Color(0xFFFFC44D),size:22),const SizedBox(width:7),Expanded(child:Text(tr('Menu Cepat'),style:TextStyle(color:Colors.white,fontSize:16,fontWeight:FontWeight.w800))),TextButton(onPressed:()=>onGo(1),child:Text(tr('Lihat Semua  ›'),style:TextStyle(color:Color(0xFFB9B4A9),fontSize:11)))]),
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
              Text(tr('Data simulasi • Belum terhubung ke layanan keuangan nyata'),style:TextStyle(fontSize:9,color:Color(0xFF68738C))),
            ]))),
          )),
        ]),
      );
    });
}
Widget _roundHeaderButton(BuildContext context,IconData icon){
 final dark=Theme.of(context).brightness==Brightness.dark;
 final ink=dark?Colors.white:const Color(0xFF263149);
 return Container(width:37,height:37,decoration:BoxDecoration(color:dark?Colors.white.withOpacity(.08):const Color(0xFFDCE2ED),shape:BoxShape.circle,border:Border.all(color:dark?Colors.white.withOpacity(.16):const Color(0xFFBFC8D8))),child:Icon(icon,color:ink,size:20));
}
Widget _smallPill(BuildContext context,String text,{bool green=false}) {
  final dark=Theme.of(context).brightness==Brightness.dark;
  final accent=green?const Color(0xFFD6AD70):const Color(0xFF68738C);
  return Container(
    padding:const EdgeInsets.symmetric(horizontal:10,vertical:6),
    decoration:BoxDecoration(color:accent.withOpacity(dark ? .30 : .12),borderRadius:BorderRadius.circular(20),border:Border.all(color:accent.withOpacity(dark ? .8 : .55))),
    child:Text(tr(text),style:TextStyle(color:dark?const Color(0xFFF2EEE7):const Color(0xFF344055),fontSize:10,fontWeight:FontWeight.w700)),
  );
}
class _BusinessHealthCard extends StatelessWidget {
 final DemoLedger ledger;
 const _BusinessHealthCard({required this.ledger});
 @override Widget build(BuildContext context) {
  final denominator=(ledger.openingBalance+ledger.income).clamp(1.0,double.infinity);
  final liquidity=(ledger.balance/denominator).clamp(0.0,1.0);
  final margin=ledger.income<=0 ? .62 : (.55+(ledger.profit/ledger.income).clamp(-.5,.5)).clamp(.1,1.0);
  final score=((liquidity*.45+margin*.55)*100).round().clamp(0,100).toInt();
  final tone=score>=70?const Color(0xFF35C98A):(score>=45?const Color(0xFFE6B45C):const Color(0xFFEF626C));
  final status=score>=70?'Baik':(score>=45?'Perlu dipantau':'Perlu ditinjau');
  final dark=Theme.of(context).brightness==Brightness.dark;
  return Container(
   width:double.infinity,padding:const EdgeInsets.all(16),
   decoration:BoxDecoration(
    gradient:LinearGradient(colors:dark?[const Color(0xE81A1A1A),const Color(0xE8101010)]:[Colors.white,const Color(0xFFF7F8FB)]),
    borderRadius:BorderRadius.circular(20),
    border:Border.all(color:tone.withOpacity(dark ? .55 : .35)),
    boxShadow:[BoxShadow(color:tone.withOpacity(.08),blurRadius:18,offset:const Offset(0,6))],
   ),
   child:Row(children:[
    SizedBox(width:102,height:102,child:CustomPaint(painter:_BusinessHealthRingPainter(score:score,color:tone),child:Center(child:Column(mainAxisSize:MainAxisSize.min,children:[
     Text('$score',style:TextStyle(fontSize:27,fontWeight:FontWeight.w900,color:dark?Colors.white:const Color(0xFF172033),height:1)),
     Text('/ 100',style:TextStyle(fontSize:9,color:dark?Colors.white60:Colors.black54)),
    ])))),
    const SizedBox(width:15),
    Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
     Text(tr('Business Health Score'),style:TextStyle(fontSize:15,fontWeight:FontWeight.w800,color:dark?Colors.white:const Color(0xFF172033))),
     const SizedBox(height:5),
     Text(tr(status),style:TextStyle(color:tone,fontWeight:FontWeight.w800,fontSize:12)),
     const SizedBox(height:6),
     Text(tr('A demo indicator based on cash position and operating margin.'),style:TextStyle(color:dark?const Color(0xFFB9B4A9):const Color(0xFF586174),fontSize:10,height:1.45)),
    ])),
   ]),
  );
 }
}
class _BusinessHealthRingPainter extends CustomPainter {
 final int score;final Color color;
 const _BusinessHealthRingPainter({required this.score,required this.color});
 @override void paint(Canvas canvas,Size size) {
  final rect=Offset(8,8)&Size(size.width-16,size.height-16);
  canvas.drawArc(rect,-math.pi/2,math.pi*2,false,Paint()..color=const Color(0xFF68738C).withOpacity(.22)..style=PaintingStyle.stroke..strokeWidth=9..strokeCap=StrokeCap.round);
  canvas.drawArc(rect,-math.pi/2,math.pi*2*score/100,false,Paint()..color=color..style=PaintingStyle.stroke..strokeWidth=9..strokeCap=StrokeCap.round);
 }
 @override bool shouldRepaint(covariant _BusinessHealthRingPainter old)=>old.score!=score||old.color!=color;
}
class _GlowMetric extends StatelessWidget {
 final IconData icon;final String title,value;final List<Color> colors;final Color? iconColor;
 const _GlowMetric({required this.icon,required this.title,required this.value,required this.colors,this.iconColor});
 @override Widget build(BuildContext context){
  final dark=Theme.of(context).brightness==Brightness.dark;
  final ink=dark?Colors.white:const Color(0xFF172033);
  return Container(padding:const EdgeInsets.symmetric(horizontal:11,vertical:10),decoration:BoxDecoration(gradient:LinearGradient(colors:dark?colors:[Colors.white,const Color(0xFFF1F3F8)]),borderRadius:BorderRadius.circular(17),border:Border.all(color:dark?Colors.white.withOpacity(.13):const Color(0xFFCBD2DF)),boxShadow:[BoxShadow(color:(dark?colors.first:const Color(0xFF9AA8BE)).withOpacity(.14),blurRadius:12,offset:const Offset(0,5))]),child:Row(children:[
   Icon(icon,color:iconColor??const Color(0xFFD6AD70),size:26),const SizedBox(width:8),Expanded(child:Column(mainAxisAlignment:MainAxisAlignment.center,crossAxisAlignment:CrossAxisAlignment.start,children:[
    Text(tr(title),style:TextStyle(color:dark?const Color(0xFFE2E5EC):const Color(0xFF586174),fontSize:10),maxLines:1,overflow:TextOverflow.ellipsis),
    const SizedBox(height:4),FittedBox(fit:BoxFit.scaleDown,alignment:Alignment.centerLeft,child:Text(value,style:TextStyle(color:ink,fontSize:compactValueFont,fontWeight:FontWeight.w900))),
   ])),
  ]));
 }
}
const double compactValueFont=13;
class _DashboardPanel extends StatelessWidget {
 final Widget child;const _DashboardPanel({required this.child});
 @override Widget build(BuildContext context){
  final dark=Theme.of(context).brightness==Brightness.dark;
  return Container(width:double.infinity,padding:const EdgeInsets.all(13),decoration:BoxDecoration(gradient:LinearGradient(colors:dark?[const Color(0xE81A1A1A),const Color(0xE8101010)]:[Colors.white,const Color(0xFFF7F8FB)]),borderRadius:BorderRadius.circular(20),border:Border.all(color:dark?const Color(0xFF68738C).withOpacity(.48):const Color(0xFFCAD1DE)),boxShadow:[BoxShadow(color:Colors.black.withOpacity(dark ? .18 : .06),blurRadius:12,offset:const Offset(0,5))]),child:child);
 }
}
class _LegendDot extends StatelessWidget {
 final Color color;final String label;const _LegendDot({required this.color,required this.label});
 @override Widget build(BuildContext context){final dark=Theme.of(context).brightness==Brightness.dark;return Row(children:[Container(width:8,height:8,decoration:BoxDecoration(color:color,shape:BoxShape.circle)),const SizedBox(width:5),Text(tr(label),style:TextStyle(color:dark?const Color(0xFFF2EEE7):const Color(0xFF394256),fontSize:10))]);}
}
class _QuickAction extends StatelessWidget {
 final IconData icon;final String label;final VoidCallback onTap;
 const _QuickAction({required this.icon,required this.label,required this.onTap});
 @override Widget build(BuildContext context){final dark=Theme.of(context).brightness==Brightness.dark;final ink=dark?Colors.white:const Color(0xFF172033);return Material(color:dark?const Color(0xFF151B2E):Colors.white,borderRadius:BorderRadius.circular(15),child:InkWell(onTap:onTap,borderRadius:BorderRadius.circular(15),child:Container(decoration:BoxDecoration(borderRadius:BorderRadius.circular(15),border:Border.all(color:dark?const Color(0xFF68738C).withOpacity(.35):const Color(0xFFCAD1DE))),padding:const EdgeInsets.symmetric(horizontal:4,vertical:9),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(icon,color:const Color(0xFFD6AD70),size:23),const SizedBox(height:7),Text(tr(label),textAlign:TextAlign.center,maxLines:2,style:TextStyle(color:ink,fontSize:9,fontWeight:FontWeight.w600))]))));}
}
class FinvoraSkylinePainter extends CustomPainter {
  final bool dark;
  const FinvoraSkylinePainter({this.dark=true});
  @override void paint(Canvas canvas,Size size){
    final wash=Paint()..shader=const LinearGradient(colors:[Color(0x00D6AD70),Color(0x443B3A35),Color(0x0010172D)],begin:Alignment.topLeft,end:Alignment.bottomRight).createShader(Offset.zero&size);
    canvas.drawRect(Offset.zero&size,wash);
    final haze=Paint()..color=const Color(0xFF68738C).withOpacity(.18);
    canvas.drawCircle(Offset(size.width*.78,size.height*.3),size.width*.35,haze);
    final p=Paint()..color=(dark?const Color(0xFF10172D):const Color(0xFFDCE2ED)).withOpacity(.82);
    final buildings=[Rect.fromLTWH(size.width*.50,size.height*.35,size.width*.10,size.height*.55),Rect.fromLTWH(size.width*.62,size.height*.20,size.width*.12,size.height*.70),Rect.fromLTWH(size.width*.77,size.height*.31,size.width*.09,size.height*.59),Rect.fromLTWH(size.width*.88,size.height*.14,size.width*.12,size.height*.76),Rect.fromLTWH(size.width*.35,size.height*.48,size.width*.12,size.height*.42)];
    for(final b in buildings){canvas.drawRRect(RRect.fromRectAndRadius(b,const Radius.circular(3)),p);final win=Paint()..color=(dark?const Color(0x66D6AD70):const Color(0xFF9AA8BE)).withOpacity(.32);for(var y=b.top+12;y<b.bottom-8;y+=18){for(var x=b.left+8;x<b.right-5;x+=13){canvas.drawRect(Rect.fromLTWH(x,y,4,6),win);}}}
    final wave=Path()..moveTo(0,size.height*.86)..quadraticBezierTo(size.width*.45,size.height*.72,size.width,size.height*.82)..lineTo(size.width,size.height)..lineTo(0,size.height)..close();
    canvas.drawPath(wave,Paint()..color=(dark?const Color(0xFF0A0E1C):const Color(0xFFE7EBF2)).withOpacity(.58));
  }
  @override bool shouldRepaint(covariant CustomPainter oldDelegate)=>false;
}
class FinvoraDashboardChart extends CustomPainter {
  void series(Canvas c, Size size, List<double> values, Color color, {bool fill=false, bool strongerFill=false}) {
    final pts=[for(var i=0;i<values.length;i++) Offset(size.width*i/(values.length-1),size.height*values[i])];
    final path=Path()..moveTo(pts.first.dx,pts.first.dy);
    for(var i=1;i<pts.length;i++){path.lineTo(pts[i].dx,pts[i].dy);}
    if(fill){
      final area=Path.from(path)..lineTo(size.width,size.height)..lineTo(0,size.height)..close();
      c.drawPath(area,Paint()..shader=LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[color.withOpacity(strongerFill ? .28 : .22),color.withOpacity(.015)]).createShader(Offset.zero&size));
    }
    c.drawPath(path,Paint()..color=color.withOpacity(.42)..style=PaintingStyle.stroke..strokeWidth=7..strokeCap=StrokeCap.round..maskFilter=const MaskFilter.blur(BlurStyle.normal,5));
    c.drawPath(path,Paint()..color=color..style=PaintingStyle.stroke..strokeWidth=2.9..strokeCap=StrokeCap.round..strokeJoin=StrokeJoin.round);
    for(final q in pts){c.drawCircle(q,4,Paint()..color=color.withOpacity(.24));c.drawCircle(q,2.7,Paint()..color=color);}
  }
  @override void paint(Canvas c,Size s){
    final grid=Paint()..color=const Color(0xFF8993A8).withOpacity(.28)..strokeWidth=1;
    for(var i=0;i<4;i++){final y=s.height*i/3;c.drawLine(Offset(0,y),Offset(s.width,y),grid);}
    series(c,s,const [.78,.57,.62,.35,.46,.58,.42,.43,.22],const Color(0xFF35C98A),fill:true);
    series(c,s,const [.91,.75,.72,.59,.57,.75,.63,.55,.39],const Color(0xFFD6AD70),fill:true,strongerFill:true);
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
    Row(children:[Text(tr('Arus kas mingguan'),style:TextStyle(fontWeight:FontWeight.bold)),Spacer(),Text(tr('7 hari terakhir'),style:TextStyle(fontSize:10,color:Colors.grey))]),const SizedBox(height:18),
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

class MarketPage extends StatelessWidget {
 const MarketPage({super.key});
 @override Widget build(BuildContext context)=>Frame(title:tr('Market Intelligence'),subtitle:tr('Ringkasan IHSG, emas, dan kurs berdasarkan acuan pasar terbaru.'),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Text(tr('Market overview'),style:TextStyle(fontWeight:FontWeight.bold,fontSize:17)),const SizedBox(height:12),
 Card(child:Padding(padding:const EdgeInsets.all(15),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Text(tr('Indeks pasar • ilustrasi'),style:TextStyle(fontWeight:FontWeight.w700,fontSize:15)),const SizedBox(height:16),
 SizedBox(height:190,width:double.infinity,child:CustomPaint(painter:MarketTrendPainter(),child:const SizedBox.expand())),
 const SizedBox(height:6),Text(tr('Grafik ilustratif berdasarkan pergerakan pasar terbaru, bukan data real-time.'),style:TextStyle(color:Colors.grey,fontSize:10)),
 ]))),
 const SizedBox(height:18),Text(tr('Watchlist'),style:TextStyle(fontWeight:FontWeight.bold,fontSize:17)),const SizedBox(height:10),
 const _MarketWatchCard(icon:Icons.account_balance_rounded,tag:'IDX',name:'Indeks Saham',symbol:'IHSG • IDX Composite',price:'5.191,50',change:'+2,57%',positive:true),
 const _MarketWatchCard(icon:Icons.workspace_premium_rounded,tag:'GOLD',name:'Emas',symbol:'Gold Spot • USD / troy ounce',price:'US\$ 3.714,20',change:'−0,55%',positive:false),
 const _MarketWatchCard(icon:Icons.currency_exchange_rounded,tag:'USD',name:'Nilai Tukar',symbol:'USD / IDR',price:'Rp 18.428',change:'−0,16%',positive:false),
 const SizedBox(height:8),Text(tr('Acuan data: penutupan/perkiraan pasar terakhir 18 Desember 2026. Angka ditampilkan sebagai ilustrasi historis, bukan kuotasi live.'),style:TextStyle(color:Colors.grey,fontSize:10,height:1.5)),const Disclaimer(),
 ]));
}
class _MarketWatchCard extends StatelessWidget {
 final IconData icon;final String tag,name,symbol,price,change;final bool positive;
 const _MarketWatchCard({required this.icon,required this.tag,required this.name,required this.symbol,required this.price,required this.change,required this.positive});
 @override Widget build(BuildContext context){
  final trendColor=positive?const Color(0xFF3997F5):const Color(0xFFE35D6A);
  return Card(child:Padding(padding:const EdgeInsets.symmetric(horizontal:13,vertical:14),child:Row(children:[
   Container(width:48,height:48,decoration:BoxDecoration(color:const Color(0xFF19363C),borderRadius:BorderRadius.circular(15)),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(icon,color:const Color(0xFFD6AD70),size:20),Text(tag,style:const TextStyle(color:Color(0xFFD6AD70),fontSize:7,fontWeight:FontWeight.w900,letterSpacing:.5))])),
   const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(tr(name),style:const TextStyle(fontWeight:FontWeight.w800,fontSize:14)),const SizedBox(height:3),Text(tr(symbol),style:const TextStyle(color:Colors.grey,fontSize:11))])),
   const SizedBox(width:6),Column(crossAxisAlignment:CrossAxisAlignment.end,children:[Text(price,style:const TextStyle(fontWeight:FontWeight.w800,fontSize:13)),const SizedBox(height:3),Row(mainAxisSize:MainAxisSize.min,children:[Icon(positive?Icons.arrow_upward_rounded:Icons.arrow_downward_rounded,color:trendColor,size:14),const SizedBox(width:3),Text(change,style:TextStyle(color:trendColor,fontSize:11,fontWeight:FontWeight.w700))])]),
  ])));
 }
}
class MarketTrendPainter extends CustomPainter {
  @override void paint(Canvas c,Size s){
    final grid=Paint()..color=const Color(0xFF8993A8).withOpacity(.28)..strokeWidth=1;
    for(var i=0;i<4;i++){final y=s.height*i/3;c.drawLine(Offset(0,y),Offset(s.width,y),grid);}
    const v=[.78,.67,.70,.43,.49,.34,.42,.23,.28,.12,.19,.08];
    final pts=[for(var i=0;i<v.length;i++)Offset(s.width*i/(v.length-1),s.height*v[i])];
    final p=Path()..moveTo(pts.first.dx,pts.first.dy);
    for(var i=1;i<pts.length;i++){p.lineTo(pts[i].dx,pts[i].dy);}
    final a=Path.from(p)..lineTo(s.width,s.height)..lineTo(0,s.height)..close();
    c.drawPath(a,Paint()..shader=const LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[Color(0x5535C98A),Color(0x1235C98A)]).createShader(Offset.zero&s));
    c.drawPath(p,Paint()..color=const Color(0x6635C98A)..style=PaintingStyle.stroke..strokeWidth=8..strokeCap=StrokeCap.round..maskFilter=const MaskFilter.blur(BlurStyle.normal,5));
    c.drawPath(p,Paint()..color=const Color(0xFF35C98A)..style=PaintingStyle.stroke..strokeWidth=2.9..strokeCap=StrokeCap.round..strokeJoin=StrokeJoin.round);
    for(final q in pts){c.drawCircle(q,4,Paint()..color=const Color(0x44D6AD70));c.drawCircle(q,2.7,Paint()..color=const Color(0xFF35C98A));}
  }
  @override bool shouldRepaint(covariant CustomPainter oldDelegate)=>false;
}
class PortfolioPage extends StatelessWidget {
 const PortfolioPage({super.key});
 @override Widget build(BuildContext context)=>AnimatedBuilder(animation:DemoLedger.instance,builder:(context,_) {
  final l=DemoLedger.instance,total=l.netWorth;
  int pct(double v)=>total<=0?0:((v/total)*100).round().clamp(0,100);
  return Frame(title:tr('Portfolio'),subtitle:tr('Ringkasan kas dan aset usaha berdasarkan transaksi demo.'),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   Card(child:Padding(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Text(tr('TOTAL ASET BERSIH (DEMO)'),style:TextStyle(fontSize:10,color:Colors.grey,letterSpacing:1)),const SizedBox(height:8),
    Text(rupiah(total),style:const TextStyle(fontSize:29,fontWeight:FontWeight.w900)),
    Text('Laba / rugi operasional: '+rupiah(l.profit),style:TextStyle(color:l.profit>=0?mint:Colors.orange,fontWeight:FontWeight.bold,fontSize:12)),
   ]))),
   const SizedBox(height:18),Text(tr('Komposisi aset'),style:TextStyle(fontWeight:FontWeight.bold,fontSize:17)),const SizedBox(height:12),
   Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(children:[
    SizedBox(width:210,height:210,child:CustomPaint(painter:PortfolioDonutPainter(values:[l.balance,l.inventoryValue,l.assetValue],total:total),child:Center(child:Column(mainAxisSize:MainAxisSize.min,children:[
     Text(tr('TOTAL ASET'),style:TextStyle(color:Colors.grey,fontSize:9,letterSpacing:1)),const SizedBox(height:5),FittedBox(fit:BoxFit.scaleDown,child:Text(rupiah(total),style:const TextStyle(fontSize:17,fontWeight:FontWeight.w900))),
    ])))),
    const SizedBox(height:16),
    Allocation(name:'Kas tersedia',amount:rupiah(l.balance),percent:pct(l.balance),color:const Color(0xFFD6AD70)),
    Allocation(name:'Persediaan',amount:rupiah(l.inventoryValue),percent:pct(l.inventoryValue),color:const Color(0xFF7FA8FF)),
    Allocation(name:'Aset / peralatan',amount:rupiah(l.assetValue),percent:pct(l.assetValue),color:const Color(0xFFFFB45C)),
   ]))),
   const SizedBox(height:12),InfoBox(title:tr('Sumber data'),body:'Nilai kas, persediaan, dan aset dihitung dari transaksi yang Anda catat. Utang dan penyusutan belum dimodelkan pada versi demo ini.'),const Disclaimer(),
  ]));
 });
}
class PortfolioDonutPainter extends CustomPainter {
 final List<double> values;final double total;
 PortfolioDonutPainter({required this.values,required this.total});
 @override void paint(Canvas c,Size s){
  const colors=[Color(0xFFD6AD70),Color(0xFF7FA8FF),Color(0xFFFFB45C)];
  final rect=Rect.fromLTWH(8,8,s.width-16,s.height-16);
  c.drawArc(rect,0,math.pi*2,false,Paint()..color=const Color(0xFF293044)..style=PaintingStyle.stroke..strokeWidth=22);
  if(total<=0)return;
  var start=-math.pi/2;
  for(var i=0;i<values.length;i++){final sweep=(values[i].clamp(0,total)/total)*math.pi*2;if(sweep>0)c.drawArc(rect,start,sweep,false,Paint()..color=colors[i]..style=PaintingStyle.stroke..strokeWidth=22);start+=sweep;}
 }
 @override bool shouldRepaint(covariant PortfolioDonutPainter old)=>old.values!=values||old.total!=total;
}
class Allocation extends StatelessWidget {
 final String name,amount;final int percent;final Color color;
 const Allocation({super.key,required this.name,required this.amount,required this.percent,required this.color});
 @override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.symmetric(vertical:7),child:Row(children:[
  Container(width:10,height:10,decoration:BoxDecoration(color:color,shape:BoxShape.circle)),const SizedBox(width:9),
  Expanded(child:Text(name,style:const TextStyle(fontWeight:FontWeight.w600,fontSize:12))),Text(amount,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:12)),
  const SizedBox(width:8),SizedBox(width:34,child:Text('$percent%',textAlign:TextAlign.end,style:const TextStyle(color:Colors.grey,fontSize:11))),
 ]));
}
class AiPage extends StatefulWidget {
 const AiPage({super.key});@override State<AiPage> createState()=>_AiPageState();
}
class _AiPageState extends State<AiPage>{
 final input=TextEditingController();final scroll=ScrollController();final messages=<Map<String,String>>[];
 @override void dispose(){input.dispose();scroll.dispose();super.dispose();}
 void send([String? suggestion]){
  final question=(suggestion??input.text).trim();if(question.isEmpty)return;
  final l=DemoLedger.instance;
  final answer='Berdasarkan simulasi usaha Anda, saldo tersedia '+rupiah(l.balance)+', pendapatan '+rupiah(l.income)+', pengeluaran '+rupiah(l.expense)+', dan laba/rugi '+rupiah(l.profit)+'. '+(l.profit>=0?'Simulasi saat ini menunjukkan surplus. Pantau arus kas dan biaya secara berkala.':'Simulasi saat ini menunjukkan defisit. Tinjau kembali pengeluaran dan sumber pendapatan.')+'\n\nJawaban ini merupakan analisis demo lokal, bukan AI online.';
  setState(()=>messages.addAll([{'role':'user','text':question},{'role':'assistant','text':answer}]));
  input.clear();
  WidgetsBinding.instance.addPostFrameCallback((_){if(scroll.hasClients)scroll.animateTo(scroll.position.maxScrollExtent,duration:const Duration(milliseconds:260),curve:Curves.easeOut);});
 }
 @override Widget build(BuildContext context){
  final started=messages.isNotEmpty;
  final dark=Theme.of(context).brightness==Brightness.dark;
  final panel=dark?const Color(0xFF151B2E):const Color(0xFFFFFFFF);
  final panelBorder=dark?const Color(0xFF68738C).withOpacity(.28):const Color(0xFFD5DCE7);
  final assistantInk=dark?Colors.white:const Color(0xFF172033);
  final mutedInk=dark?Colors.white70:const Color(0xFF596579);
  final inputFill=dark?const Color(0xFF0C1222):const Color(0xFFF0F3F8);
  return Padding(padding:EdgeInsets.all(MediaQuery.sizeOf(context).width<600?16:26),child:Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:1050),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   Text(tr('MERCIVA AI'),style:const TextStyle(fontSize:25,fontWeight:FontWeight.w800)),const SizedBox(height:5),
   Text(tr('Asisten untuk memahami konsep dan keputusan finansial.'),style:TextStyle(color:Theme.of(context).colorScheme.onSurface.withOpacity(.58))),
   const SizedBox(height:14),
   Expanded(child:Container(width:double.infinity,decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(22),border:Border.all(color:panelBorder)),child:Column(children:[
    Padding(padding:const EdgeInsets.fromLTRB(15,13,15,12),child:Row(children:[
     Container(width:42,height:42,decoration:const BoxDecoration(color:Color(0xFF19363C),shape:BoxShape.circle),child:const Icon(Icons.auto_awesome,color:Color(0xFFD6AD70))),
     const SizedBox(width:10),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('MERCIVA Assistant',style:TextStyle(color:assistantInk,fontWeight:FontWeight.w800,fontSize:14)),Text(tr('Financial companion • Demo'),style:TextStyle(color:mutedInk,fontSize:10))])),
     const Chip(label:Text('DEMO',style:TextStyle(fontSize:10)),visualDensity:VisualDensity.compact),
    ])),
    Divider(height:1,color:panelBorder),
    Expanded(child:started?ListView.builder(controller:scroll,padding:const EdgeInsets.all(14),itemCount:messages.length,itemBuilder:(context,index){
     final m=messages[index],user=m['role']=='user';
     return Align(alignment:user?Alignment.centerRight:Alignment.centerLeft,child:Container(constraints:BoxConstraints(maxWidth:MediaQuery.sizeOf(context).width*.82),margin:const EdgeInsets.only(bottom:11),padding:const EdgeInsets.symmetric(horizontal:14,vertical:12),decoration:BoxDecoration(color:user?(dark?const Color(0xFF293750):const Color(0xFFE5ECF6)):(dark?const Color(0xFF0C1222):const Color(0xFFF2F5F9)),borderRadius:BorderRadius.circular(16),border:Border.all(color:user?(dark?const Color(0xFF46516A):const Color(0xFFC8D3E2)):(dark?const Color(0xFF29334A):const Color(0xFFDCE3EC)))),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Text(user?'ANDA':'MERCIVA AI',style:TextStyle(color:user?const Color(0xFFC5CDD9):const Color(0xFFD6AD70),fontSize:9,fontWeight:FontWeight.w900,letterSpacing:.7)),const SizedBox(height:5),Text(m['text']??'',style:TextStyle(color:dark?Colors.white:const Color(0xFF172033),fontSize:13,height:1.5)),
     ])));
    }):Center(child:SingleChildScrollView(padding:const EdgeInsets.all(20),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
     Container(width:62,height:62,decoration:const BoxDecoration(color:Color(0xFF19363C),shape:BoxShape.circle),child:const Icon(Icons.auto_awesome,color:Color(0xFFD6AD70),size:30)),
     const SizedBox(height:15),Text(tr('Halo! Saya MERCIVA AI.'),style:TextStyle(color:assistantInk,fontWeight:FontWeight.w800,fontSize:18)),
     const SizedBox(height:7),Text(tr('Tanyakan hal seputar keuangan, anggaran, arus kas, dan pengelolaan bisnis Anda.'),textAlign:TextAlign.center,style:TextStyle(color:mutedInk,fontSize:13,height:1.5)),
     const SizedBox(height:22),Text(tr('CONTOH PERTANYAAN'),style:TextStyle(color:Color(0xFFD6AD70),fontSize:10,fontWeight:FontWeight.w900,letterSpacing:1)),const SizedBox(height:10),
     Wrap(alignment:WrapAlignment.center,spacing:8,runSpacing:8,children:[
      _AiSuggestion(label:'Cara membuat anggaran',dark:dark,onTap:()=>send('Cara membuat anggaran')),
      _AiSuggestion(label:'Apa itu arus kas?',dark:dark,onTap:()=>send('Apa itu arus kas?')),
      _AiSuggestion(label:'Jelaskan diversifikasi',dark:dark,onTap:()=>send('Jelaskan diversifikasi')),
     ]),
    ])))),
    Padding(padding:const EdgeInsets.fromLTRB(12,10,12,12),child:Row(crossAxisAlignment:CrossAxisAlignment.end,children:[
     Expanded(child:TextField(controller:input,minLines:1,maxLines:4,onSubmitted:(_)=>send(),style:TextStyle(color:assistantInk,fontSize:13),decoration:InputDecoration(hintText:tr('Tanyakan sesuatu kepada MERCIVA...'),hintStyle:TextStyle(color:mutedInk,fontSize:12),filled:true,fillColor:inputFill,contentPadding:const EdgeInsets.symmetric(horizontal:14,vertical:13),border:OutlineInputBorder(borderRadius:BorderRadius.circular(15),borderSide:BorderSide.none)))),
     const SizedBox(width:8),SizedBox(width:46,height:46,child:FilledButton(onPressed:()=>send(),style:FilledButton.styleFrom(backgroundColor:const Color(0xFFD6AD70),foregroundColor:const Color(0xFF101522),padding:EdgeInsets.zero,shape:const CircleBorder()),child:const Icon(Icons.arrow_upward_rounded))),
    ])),
   ]))),
  ]))));
 }
}
class _AiSuggestion extends StatelessWidget {
 final String label;final bool dark;final VoidCallback onTap;
 const _AiSuggestion({required this.label,required this.dark,required this.onTap});
 @override Widget build(BuildContext context)=>ActionChip(label:Text(label,style:TextStyle(fontSize:11,color:dark?Colors.white:const Color(0xFF172033))),onPressed:onTap,backgroundColor:dark?const Color(0xFF202B42):const Color(0xFFE9EEF6),side:BorderSide(color:const Color(0xFFD6AD70).withOpacity(.45)),labelStyle:TextStyle(color:dark?Colors.white:const Color(0xFF172033)));
}

IconData _businessTypeIcon(String v){switch(v){case 'Kuliner':return Icons.restaurant_rounded;case 'Retail / Toko':return Icons.storefront_rounded;case 'Kafe / Restoran':return Icons.local_cafe_rounded;case 'Fashion':return Icons.checkroom_rounded;case 'Manufaktur':return Icons.precision_manufacturing_rounded;case 'Pertanian':return Icons.agriculture_rounded;case 'Jasa / Konsultan':return Icons.support_agent_rounded;case 'E-commerce':return Icons.shopping_cart_checkout_rounded;case 'Teknologi':return Icons.devices_rounded;case 'Konstruksi':return Icons.construction_rounded;case 'Pendidikan':return Icons.school_rounded;default:return Icons.business_center_rounded;}}
class BusinessPage extends StatefulWidget { const BusinessPage({super.key}); @override State<BusinessPage> createState()=>_BusinessPageState(); }
class _BusinessPageState extends State<BusinessPage> {
  static const types=['Kuliner','Retail / Toko','Kafe / Restoran','Fashion','Manufaktur','Pertanian','Jasa / Konsultan','E-commerce','Teknologi','Konstruksi','Pendidikan','Lainnya'];
  Future<void> _simpleEntry(String title,String category,{bool income=false}) async {
    final name=TextEditingController(text:title),amount=TextEditingController(),note=TextEditingController();
    final ok=await showDialog<bool>(context:context,builder:(c)=>AlertDialog(title:Text(title),content:SingleChildScrollView(child:Column(mainAxisSize:MainAxisSize.min,children:[
      TextField(controller:name,decoration:InputDecoration(labelText:tr('Keterangan'))),
      TextField(controller:amount,keyboardType:const TextInputType.numberWithOptions(decimal:true),inputFormatters:[ThousandsSeparatorInputFormatter()],decoration:InputDecoration(labelText:tr('Nominal (Rp)'))),
      TextField(controller:note,decoration:InputDecoration(labelText:tr('Catatan'))),
    ])),actions:[TextButton(onPressed:()=>Navigator.pop(c,false),child:Text(tr('Batal'))),FilledButton(onPressed:()=>Navigator.pop(c,true),child:Text(tr('Simpan')))]));
    if(ok==true){final n=double.tryParse(amount.text.replaceAll('.','').replaceAll(',','.').trim());if(n==null||n<=0||(!income&&n>DemoLedger.instance.balance)){if(mounted)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(tr('Nominal tidak valid atau saldo tidak cukup.'))));}else{DemoLedger.instance.add(DemoTransaction(id:DateTime.now().microsecondsSinceEpoch.toString(),title:name.text.trim().isEmpty?title:name.text.trim(),category:category,amount:n,isIncome:income,date:DateTime.now(),note:note.text.trim()));}}
    name.dispose();amount.dispose();note.dispose();
  }
  Future<void> _stockEntry({required bool sale}) async {
    final item=TextEditingController(),qty=TextEditingController(),amount=TextEditingController();
    final ok=await showDialog<bool>(context:context,builder:(c)=>AlertDialog(title:Text(sale?'Catat penjualan':'Pembelian bahan / stok'),content:Column(mainAxisSize:MainAxisSize.min,children:[
      TextField(controller:item,decoration:InputDecoration(labelText:tr('Nama barang / produk'))),
      TextField(controller:qty,keyboardType:TextInputType.number,decoration:InputDecoration(labelText:tr('Jumlah unit'))),
      TextField(controller:amount,keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:InputDecoration(labelText:sale?'Total penjualan (Rp)':'Total pembelian (Rp)')),
    ]),actions:[TextButton(onPressed:()=>Navigator.pop(c,false),child:Text(tr('Batal'))),FilledButton(onPressed:()=>Navigator.pop(c,true),child:Text(tr('Simpan')))]));
    if(ok==true){final q=int.tryParse(qty.text.trim())??0;final a=double.tryParse(amount.text.replaceAll('.','').replaceAll(',','.').trim())??0;final ok=sale?DemoLedger.instance.sellStock(item.text.trim(),q,a):DemoLedger.instance.buyStock(item.text.trim(),q,a);if(!ok&&mounted)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(sale?'Stok tidak cukup atau data penjualan tidak valid.':'Pembelian gagal. Periksa saldo dan jumlah.')));}
    item.dispose();qty.dispose();amount.dispose();
  }
  Future<void> _capital() async {
    final c=TextEditingController(text:formatThousands(DemoLedger.instance.openingBalance));
    final ok=await showDialog<bool>(context:context,builder:(x)=>AlertDialog(title:Text(tr('Atur modal awal')),content:TextField(controller:c,keyboardType:TextInputType.number,inputFormatters:[ThousandsSeparatorInputFormatter()],decoration:InputDecoration(labelText:tr('Modal awal (Rp)'))),actions:[TextButton(onPressed:()=>Navigator.pop(x,false),child:Text(tr('Batal'))),FilledButton(onPressed:()=>Navigator.pop(x,true),child:Text(tr('Simpan')))]));
    if(ok==true){final n=double.tryParse(c.text.replaceAll('.','').replaceAll(',','.'));if(n!=null&&n>0)DemoLedger.instance.setOpeningBalance(n);}c.dispose();
  }
  @override Widget build(BuildContext context)=>AnimatedBuilder(animation:DemoLedger.instance,builder:(context,_) {
    final l=DemoLedger.instance;
    return Frame(title:tr('Bisnis & Operasional'),subtitle:tr('Pilih bidang usaha dan jalankan aktivitas bisnis dengan modal demo.'),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Card(child:Padding(padding:const EdgeInsets.all(16),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(tr('PROFIL USAHA'),style:TextStyle(fontSize:10,letterSpacing:1.2,color:mint,fontWeight:FontWeight.bold)),
        const SizedBox(height:8),Text(tr('Jenis usaha'),style:TextStyle(fontWeight:FontWeight.bold)),
        DropdownButtonFormField<String>(value:l.businessType,items:types.map((v)=>DropdownMenuItem(value:v,child:Row(children:[Icon(_businessTypeIcon(v),color:mint,size:20),const SizedBox(width:10),Text(v)]))).toList(),selectedItemBuilder:(context)=>types.map((v)=>Row(children:[Icon(_businessTypeIcon(v),color:mint,size:19),const SizedBox(width:9),Text(v)])).toList(),onChanged:(v){if(v!=null)l.setBusinessType(v);},decoration:const InputDecoration(border:OutlineInputBorder(),prefixIcon:Icon(Icons.storefront_outlined))),
        const SizedBox(height:12),Row(children:[Expanded(child:Text('Modal awal\n'+rupiah(l.openingBalance),style:const TextStyle(fontSize:12))),Expanded(child:Text(tr('Kas tersedia')+'\n'+rupiah(l.balance),style:const TextStyle(fontSize:12,fontWeight:FontWeight.bold,color:mint))),IconButton(onPressed:l.transactions.isEmpty?_capital:null,icon:const Icon(Icons.edit_outlined),tooltip:tr('Ubah modal awal'))]),
        Text(tr('Modal awal dapat diubah sebelum transaksi pertama.'),style:TextStyle(fontSize:10,color:Colors.grey)),
      ]))),
      const SizedBox(height:14),Text(tr('Kelola aktivitas usaha'),style:TextStyle(fontSize:17,fontWeight:FontWeight.bold)),const SizedBox(height:8),
      GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:MediaQuery.sizeOf(context).width>650?3:2,childAspectRatio:1.7,crossAxisSpacing:9,mainAxisSpacing:9,children:[
        _ActionTile(icon:Icons.shopping_basket_outlined,title:tr('Beli bahan / stok'),subtitle:tr('Tambah persediaan'),onTap:()=>_stockEntry(sale:false)),
        _ActionTile(icon:Icons.point_of_sale_outlined,title:tr('Penjualan'),subtitle:tr('Kurangi stok, tambah kas'),onTap:()=>_stockEntry(sale:true)),
        _ActionTile(icon:Icons.precision_manufacturing_outlined,title:tr('Biaya produksi'),subtitle:tr('Bahan, tenaga, proses'),onTap:()=>_simpleEntry('Biaya produksi','Produksi')),
        _ActionTile(icon:Icons.people_alt_outlined,title:tr('Gaji karyawan'),subtitle:tr('Pengeluaran SDM'),onTap:()=>_simpleEntry('Pembayaran gaji','Gaji')),
        _ActionTile(icon:Icons.campaign_outlined,title:'Pemasaran',subtitle:tr('Promosi dan iklan'),onTap:()=>_simpleEntry('Biaya pemasaran','Pemasaran')),
        _ActionTile(icon:Icons.receipt_long_outlined,title:tr('Operasional'),subtitle:tr('Sewa, listrik, logistik'),onTap:()=>_simpleEntry('Biaya operasional','Operasional')),
        _ActionTile(icon:Icons.precision_manufacturing,title:tr('Aset / peralatan'),subtitle:tr('Pembelian perlengkapan'),onTap:()=>_simpleEntry('Pembelian aset / peralatan','Aset')),
        _ActionTile(icon:Icons.apartment_outlined,title:tr('Ekspansi cabang'),subtitle:tr('Renovasi dan pembukaan'),onTap:()=>_simpleEntry('Biaya ekspansi cabang','Ekspansi')),
        _ActionTile(icon:Icons.trending_up,title:tr('Pendapatan lain'),subtitle:tr('Pemasukan non-penjualan'),onTap:()=>_simpleEntry('Pendapatan lain','Pendapatan lain',income:true)),
      ]),
      const SizedBox(height:18),Text(tr('Persediaan saat ini'),style:TextStyle(fontSize:17,fontWeight:FontWeight.bold)),
      if(l.stock.isEmpty) Card(child:Padding(padding:const EdgeInsets.all(16),child:Text(tr('Belum ada stok. Gunakan “Beli bahan / stok” untuk menambahkan barang.'),style:TextStyle(color:Colors.grey))))
      else ...l.stock.entries.map((e)=>Card(child:ListTile(leading:const Icon(Icons.inventory_2_outlined,color:mint),title:Text(e.key),subtitle:Text(tr('Nilai perkiraan: ')+rupiah(e.value*(l.stockUnitCost[e.key]??0))),trailing:Text('${e.value} unit',style:const TextStyle(fontWeight:FontWeight.bold))))),
      Card(child:Padding(padding:const EdgeInsets.all(15),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(tr('Ringkasan usaha'),style:TextStyle(fontWeight:FontWeight.bold)),const SizedBox(height:10),
        _summary('Total pemasukan',rupiah(l.income),const Color(0xFF35C98A)),_summary('Total pengeluaran',rupiah(l.expense),const Color(0xFFEF626C)),_summary('Laba / rugi simulasi',rupiah(l.profit),l.profit>=0?mint:Colors.orange),_summary('Nilai persediaan',rupiah(l.inventoryValue),Colors.blueAccent),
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
    return Frame(title:tr('Simulasi Keputusan'),subtitle:tr('Uji perubahan penjualan, biaya, dan rencana ekspansi berdasarkan transaksi demo.'),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Card(child:Padding(padding:const EdgeInsets.all(17),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(tr('ASUMSI SKENARIO'),style:TextStyle(fontSize:10,letterSpacing:1.2,color:mint,fontWeight:FontWeight.bold)),
        const SizedBox(height:12),_slider('Perubahan penjualan',salesChange,-50,100,(v)=>setState(()=>salesChange=v),'${salesChange.toStringAsFixed(0)}%'),
        _slider('Perubahan biaya operasional',costChange,-30,80,(v)=>setState(()=>costChange=v),'${costChange.toStringAsFixed(0)}%'),
        _slider('Anggaran ekspansi',expansion,0,l.balance.clamp(0,1000000000).toDouble(),(v)=>setState(()=>expansion=v),rupiah(expansion)),
      ]))),
      const SizedBox(height:12),Card(child:Padding(padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(tr('HASIL PROYEKSI'),style:TextStyle(fontSize:10,letterSpacing:1.2,color:mint,fontWeight:FontWeight.bold)),
        const SizedBox(height:8),Text(rupiah(projectedProfit),style:TextStyle(fontSize:29,fontWeight:FontWeight.w900,color:projectedProfit>=0?mint:Colors.orange)),
        Text(tr('Estimasi hasil setelah perubahan asumsi dan anggaran ekspansi.'),style:TextStyle(fontSize:11,color:Colors.grey)),
        const Divider(height:24),_resultRow('Proyeksi pendapatan',rupiah(projectedIncome)),_resultRow('Proyeksi biaya + HPP',rupiah(projectedCost)),_resultRow('Kas setelah anggaran ekspansi',rupiah(afterCash)),
      ]))),
      if(l.transactions.isEmpty) InfoBox(title:tr('Belum ada dasar transaksi'),body:'Catat pembelian, biaya, dan penjualan di menu Bisnis atau Keuangan agar simulasi memakai data usaha Anda.'),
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
  @override
  Widget build(BuildContext context) => Frame(
    title: tr('MERCIVA Academy'),
    subtitle: tr('Perpustakaan pembelajaran bisnis, keuangan, dan ekonomi.'),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Card(child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(children: [
          const Icon(Icons.school_outlined, color: mint, size: 30),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr('12 bidang pembelajaran'), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            Text(tr('48 materi terstruktur untuk belajar bertahap.'), style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ])),
        ]),
      )),
      const SizedBox(height: 12),
      ...mercivaAcademy.map((category) => _AcademyCategorySection(category: category)),
    ]),
  );
}

class _AcademyCategorySection extends StatelessWidget {
  final AcademyCategory category;
  const _AcademyCategorySection({required this.category});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.only(left: 3, bottom: 8),
        child: Row(children: [
          Icon(category.icon, color: mint, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(tr(category.name), style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800))),
          Text('${category.articles.length} '+tr('materi'), style: const TextStyle(color: Colors.grey, fontSize: 10)),
        ]),
      ),
      ...category.articles.map((article) => _AcademyArticleCard(article: article, category: category.name)),
    ]),
  );
}

class _AcademyArticleCard extends StatelessWidget {
  final AcademyArticle article;
  final String category;
  const _AcademyArticleCard({required this.article, required this.category});
  @override
  Widget build(BuildContext context) => Card(
    child: InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (sheetContext) => SafeArea(
          child: FractionallySizedBox(
            heightFactor: .92,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 8, 22, 20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(tr(category), style: const TextStyle(color: mint, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
                const SizedBox(height: 8),
                Text(tr(article.title), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                Text(tr(article.summary) + ' • ' + tr(article.level), style: const TextStyle(color: Colors.grey, fontSize: 12)),
                const Divider(height: 24),
                Expanded(child: SingleChildScrollView(
                  child: SelectableText(
                    article.content,
                    style: TextStyle(fontSize: 15, height: 1.7, color: Theme.of(sheetContext).colorScheme.onSurface),
                  ),
                )),
                Align(alignment: Alignment.centerRight, child: TextButton(
                  onPressed: () => Navigator.pop(sheetContext),
                  child: Text(tr('Tutup')),
                )),
              ]),
            ),
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
        child: Row(children: [
          const CircleAvatar(backgroundColor: Color(0x2242D6A0), child: Icon(Icons.menu_book_outlined, color: mint)),
          const SizedBox(width: 11),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tr(article.title), style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
            const SizedBox(height: 3),
            Text(tr(article.summary), style: const TextStyle(color: Colors.grey, fontSize: 11)),
            const SizedBox(height: 4),
            Text(tr(article.level), style: const TextStyle(color: mint, fontSize: 10, fontWeight: FontWeight.w700)),
          ])),
          const Icon(Icons.chevron_right_rounded, color: Colors.grey),
        ]),
      ),
    ),
  );
}

class ProfilePage extends StatelessWidget {
  final bool dark;final String language;final VoidCallback onTheme;final ValueChanged<String> onLanguage;
  const ProfilePage({super.key,required this.dark,required this.language,required this.onTheme,required this.onLanguage});
  @override Widget build(BuildContext context)=>Frame(title:tr('Profil & Pengaturan'),subtitle:tr('Atur pengalaman penggunaan MERCIVA.'),child:Column(children:[
    Card(child:ListTile(leading:const CircleAvatar(backgroundColor:Color(0x2242D6A0),child:Icon(Icons.person_outline,color:mint)),title:Text(tr('Pengguna MERCIVA'),style:const TextStyle(fontWeight:FontWeight.bold)),subtitle:Text(tr('Personal workspace')),trailing:Chip(label:Text(tr('DEMO'))))),
    Card(child:Column(children:[
      SwitchListTile(value:dark,onChanged:(_)=>onTheme(),secondary:const Icon(Icons.dark_mode_outlined),title:Text(tr('Mode gelap')),subtitle:Text(tr('Sesuaikan tampilan aplikasi'))),
      const Divider(height:1),
      ListTile(leading:const Icon(Icons.language),title:Text(tr('Bahasa')),subtitle:Text(tr(language)),trailing:DropdownButton<String>(value:language,underline:const SizedBox(),items:const ['Indonesia','English','中文','日本語','한국어','Deutsch','Français'].map((v)=>DropdownMenuItem(value:v,child:Text(tr(v)))).toList(),onChanged:(v){if(v!=null)onLanguage(v);})),
      const Divider(height:1),ListTile(leading:const Icon(Icons.security_outlined),title:Text(tr('Keamanan & privasi')),subtitle:Text(tr('Pengaturan keamanan (demo)'))),
      ListTile(leading:const Icon(Icons.help_outline),title:Text(tr('Pusat bantuan')),subtitle:Text(tr('Panduan penggunaan MERCIVA'))),
      ListTile(leading:const Icon(Icons.info_outline),title:Text(tr('Tentang MERCIVA')),subtitle:Text(tr('Financial Intelligence Platform'))),
    ])),const Disclaimer(),
  ]));
}
class Disclaimer extends StatelessWidget {
  const Disclaimer({super.key});
  @override Widget build(BuildContext context)=>const Padding(padding:EdgeInsets.symmetric(vertical:16),child:Text('Catatan: angka dan grafik pada versi ini adalah data simulasi, bukan data pasar real-time atau rekomendasi investasi.',style:TextStyle(fontSize:10,color:Colors.grey,height:1.5)));
}

// Trigger APK build for the approved MERCIVA UI refresh.
