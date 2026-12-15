import 'package:flutter/material.dart';

void main() => runApp(const FinvoraApp());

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
  final double openingBalance = 100000000;
  final List<DemoTransaction> transactions = [];
  double get income => transactions.where((t) => t.isIncome).fold(0.0, (a,t) => a+t.amount);
  double get expense => transactions.where((t) => !t.isIncome).fold(0.0, (a,t) => a+t.amount);
  double get balance => openingBalance + income - expense;
  double get profit => income - expense;
  double get netWorth => balance;
  void add(DemoTransaction t) { transactions.insert(0,t); notifyListeners(); }
  void remove(String id) { transactions.removeWhere((t)=>t.id==id); notifyListeners(); }
  void reset() { transactions.clear(); notifyListeners(); }
}
String rupiah(double n) => 'Rp ' + n.round().toString();


const mint = Color(0xFF42D6A0);
const darkBg = Color(0xFF101722);
const darkCard = Color(0xFF192332);


class FinvoraLogoMark extends StatelessWidget {
  final double size;
  const FinvoraLogoMark({super.key, this.size = 40});
  @override
  Widget build(BuildContext context) => SizedBox(
    width: size, height: size,
    child: CustomPaint(painter: _FinvoraLogoPainter()),
  );
}
class _FinvoraLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 108;
    canvas.save();
    canvas.scale(scale);
    final bg = Paint()..color = const Color(0xFF061331);
    canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(0,0,108,108),const Radius.circular(25)),bg);
    final f = Paint()..color = const Color(0xFF16A9F5);
    final fPath = Path()
      ..moveTo(24,82)..lineTo(35,26)..quadraticBezierTo(37,17,47,17)
      ..lineTo(83,17)..lineTo(77,29)..lineTo(49,29)
      ..lineTo(46,43)..lineTo(73,43)..lineTo(67,55)
      ..lineTo(43,55)..lineTo(38,75)..close();
    canvas.drawPath(fPath,f);
    final arrow = Paint()..color = const Color(0xFF39E6B1)..style=PaintingStyle.stroke..strokeWidth=7..strokeCap=StrokeCap.round..strokeJoin=StrokeJoin.round;
    final arrowPath = Path()..moveTo(29,84)..quadraticBezierTo(57,78,75,58)..lineTo(87,43);
    canvas.drawPath(arrowPath,arrow);
    final head = Paint()..color = const Color(0xFF39E6B1);
    final headPath = Path()..moveTo(74,42)..lineTo(91,35)..lineTo(89,54)..close();
    canvas.drawPath(headPath,head);
    canvas.restore();
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class FinvoraApp extends StatefulWidget {
  const FinvoraApp({super.key});
  @override State<FinvoraApp> createState() => _FinvoraAppState();
}
class _FinvoraAppState extends State<FinvoraApp> {
  bool dark = true;
  String language = 'Indonesia';
  @override Widget build(BuildContext context) => MaterialApp(
    title: 'FINVORA', debugShowCheckedModeBanner: false,
    themeMode: dark ? ThemeMode.dark : ThemeMode.light,
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF168B68)), scaffoldBackgroundColor: const Color(0xFFF4F7F6)),
    darkTheme: ThemeData(useMaterial3: true, colorScheme: const ColorScheme.dark(primary: mint, surface: darkCard), scaffoldBackgroundColor: darkBg),
    home: FinvoraShell(dark: dark, language: language, onTheme: () => setState(() => dark = !dark), onLanguage: (v) => setState(() => language = v)),
  );
}

const navNames = ['Beranda','Keuangan & Transaksi','Market Intelligence','Portfolio','FINVORA AI','Kesehatan Bisnis','Simulasi Keputusan','Academy','Profil & Pengaturan'];
const navIcons = [Icons.grid_view_rounded,Icons.receipt_long,Icons.query_stats_rounded,Icons.account_balance_wallet_outlined,Icons.auto_awesome,Icons.health_and_safety_outlined,Icons.tune_rounded,Icons.school_outlined,Icons.person_outline_rounded];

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
      DashboardPage(onGo:go),const TransactionsPage(),const MarketPage(),const PortfolioPage(),const AiPage(),
      const BusinessPage(),const SimulatorPage(),const AcademyPage(),
      ProfilePage(dark:widget.dark,language:widget.language,onTheme:widget.onTheme,onLanguage:widget.onLanguage),
    ];
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading:false,title:Row(children:[
        const FinvoraLogoMark(size:34),
        const SizedBox(width:10),const Text('FINVORA',style:TextStyle(fontWeight:FontWeight.w900,letterSpacing:2)),
        const SizedBox(width:8),Text('• Financial Intelligence',style:TextStyle(fontSize:11,color:Theme.of(context).colorScheme.onSurface.withOpacity(.55))),
      ]),actions:[IconButton(onPressed:()=>showDialog(context:context,builder:(c)=>AlertDialog(title:const Text('Notifikasi'),content:const Text('Belum ada notifikasi baru.'),actions:[TextButton(onPressed:()=>Navigator.pop(c),child:const Text('Tutup'))])),icon:const Icon(Icons.notifications_none_rounded)),const SizedBox(width:8)]),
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
                    title: Text(navNames[i], style: const TextStyle(fontSize: 12)),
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
                      title: Text(navNames[k]),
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
        destinations: const [
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.receipt_long), label: 'Transaksi'),
          NavigationDestination(icon: Icon(Icons.query_stats_rounded), label: 'Market'),
          NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), label: 'Portfolio'),
          NavigationDestination(icon: Icon(Icons.auto_awesome), label: 'AI'),
          NavigationDestination(icon: Icon(Icons.apps_rounded), label: 'Lainnya'),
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
        SegmentedButton<bool>(segments:const [ButtonSegment(value:false,label:Text('Pengeluaran'),icon:Icon(Icons.north_east)),ButtonSegment(value:true,label:Text('Pendapatan'),icon:Icon(Icons.south_west))],selected:{isIncome},onSelectionChanged:(v)=>setModal(()=>{isIncome=v.first;category=isIncome?'Penjualan':'Operasional';})),
        const SizedBox(height:12),
        TextField(controller:titleCtrl,decoration:const InputDecoration(labelText:'Nama transaksi',hintText:'Contoh: Beli bahan baku')),
        TextField(controller:amountCtrl,keyboardType:const TextInputType.numberWithOptions(decimal:true),decoration:const InputDecoration(labelText:'Nominal (Rp)',hintText:'Contoh: 250000')),
        const SizedBox(height:8),
        DropdownButtonFormField<String>(value:category,decoration:const InputDecoration(labelText:'Kategori'),items:(isIncome?['Penjualan','Jasa','Pendapatan lain']:['Operasional','Belanja stok','Gaji','Sewa','Transportasi','Pemasaran','Lainnya']).map((v)=>DropdownMenuItem(value:v,child:Text(v))).toList(),onChanged:(v)=>setModal(()=>category=v??category)),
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
    return Frame(title:'Keuangan & Transaksi',subtitle:'Gunakan saldo virtual untuk menjalankan bisnis simulasi.',child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Card(child:Padding(padding:const EdgeInsets.all(17),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const Row(children:[Icon(Icons.science_outlined,color:mint),SizedBox(width:8),Text('MODE DEMO • UANG VIRTUAL',style:TextStyle(color:mint,fontWeight:FontWeight.bold,fontSize:11))]),
        const SizedBox(height:12),const Text('Saldo tersedia',style:TextStyle(color:Colors.grey,fontSize:12)),
        Text(rupiah(ledger.balance),style:const TextStyle(fontSize:27,fontWeight:FontWeight.w900)),
        const SizedBox(height:12),Row(children:[Expanded(child:Text('Modal awal\n'+rupiah(ledger.openingBalance),style:const TextStyle(fontSize:11))),Expanded(child:Text('Pendapatan\n'+rupiah(ledger.income),style:const TextStyle(color:mint,fontSize:11))),Expanded(child:Text('Pengeluaran\n'+rupiah(ledger.expense),style:const TextStyle(color:Colors.orange,fontSize:11)))]),
      ]))),
      const SizedBox(height:12),SizedBox(width:double.infinity,child:FilledButton.icon(onPressed:addTransaction,icon:const Icon(Icons.add),label:const Text('Tambah transaksi'))),
      const SizedBox(height:16),Row(children:[const Expanded(child:Text('Riwayat transaksi',style:TextStyle(fontWeight:FontWeight.bold,fontSize:17))),TextButton.icon(onPressed:()=>showDialog(context:context,builder:(c)=>AlertDialog(title:const Text('Reset simulasi?'),content:const Text('Semua transaksi demo akan dihapus dan saldo kembali ke modal awal.'),actions:[TextButton(onPressed:()=>Navigator.pop(c),child:const Text('Batal')),FilledButton(onPressed:(){DemoLedger.instance.reset();Navigator.pop(c);},child:const Text('Reset'))])),icon:const Icon(Icons.restart_alt),label:const Text('Reset'))]),
      if(ledger.transactions.isEmpty) const Card(child:Padding(padding:EdgeInsets.all(22),child:Center(child:Text('Belum ada transaksi. Coba catat pembelian atau penjualan pertama Anda.',textAlign:TextAlign.center,style:TextStyle(color:Colors.grey)))))
      else ...ledger.transactions.map((t)=>Card(child:ListTile(leading:CircleAvatar(backgroundColor:(t.isIncome?mint:Colors.orange).withOpacity(.14),child:Icon(t.isIncome?Icons.south_west:Icons.north_east,color:t.isIncome?mint:Colors.orange)),title:Text(t.title,style:const TextStyle(fontWeight:FontWeight.bold)),subtitle:Text(t.category+' • '+t.date.day.toString()+'/'+t.date.month.toString()),trailing:Row(mainAxisSize:MainAxisSize.min,children:[Text((t.isIncome?'+ ':'− ')+rupiah(t.amount),style:TextStyle(fontWeight:FontWeight.bold,color:t.isIncome?mint:Colors.orange)),IconButton(tooltip:'Hapus',onPressed:()=>DemoLedger.instance.remove(t.id),icon:const Icon(Icons.delete_outline,size:19))])))),
      const Disclaimer(),
    ]));
  });
}

class DashboardPage extends StatelessWidget {
  final ValueChanged<int> onGo; const DashboardPage({super.key,required this.onGo});
  @override Widget build(BuildContext context)=>AnimatedBuilder(animation:DemoLedger.instance,builder:(context,_)=>Frame(title:'Selamat datang di FINVORA',subtitle:'Ringkasan keuangan Anda dalam satu tempat.',child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Container(width:double.infinity,padding:const EdgeInsets.all(23),decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xFF176B58),Color(0xFF183D50)]),borderRadius:BorderRadius.circular(23)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Text('TOTAL NET WORTH',style:TextStyle(color:Colors.white70,fontSize:11,letterSpacing:1.2)),SizedBox(height:12),
      Text(rupiah(DemoLedger.instance.netWorth),style:TextStyle(color:Colors.white,fontSize:30,fontWeight:FontWeight.w900)),SizedBox(height:8),
      Row(children:[Icon(Icons.trending_up,color:Color(0xFF9AF0C9),size:17),SizedBox(width:5),Text('+8,4% bulan ini  •  DATA SIMULASI',style:TextStyle(color:Color(0xFFB9F5D8),fontSize:11,fontWeight:FontWeight.bold))]),
    ])),
    const SizedBox(height:14),
    LayoutBuilder(builder:(c,b){final n=b.maxWidth>700?3:1;return GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:n,mainAxisSpacing:10,crossAxisSpacing:10,childAspectRatio:n==1?3.1:2.1,children:[
      Metric(title:'Pemasukan',value:rupiah(DemoLedger.instance.income),note:'Total pendapatan demo',icon:Icons.south_west,color:mint),
      Metric(title:'Pengeluaran',value:rupiah(DemoLedger.instance.expense),note:'Total pengeluaran demo',icon:Icons.north_east,color:Color(0xFFFFB45C)),
      Metric(title:'Laba bersih',value:rupiah(DemoLedger.instance.profit),note:'Pendapatan dikurangi biaya',icon:Icons.savings_outlined,color:Color(0xFF7FA8FF)),
    ]);}),
    const SizedBox(height:22),const Text('Ringkasan arus kas',style:TextStyle(fontWeight:FontWeight.bold,fontSize:17)),const SizedBox(height:10),const CashCard(),
    const SizedBox(height:22),const Text('Jelajahi FINVORA',style:TextStyle(fontWeight:FontWeight.bold,fontSize:17)),const SizedBox(height:10),
    LayoutBuilder(builder:(c,b){final n=b.maxWidth>700?4:2;return GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:n,mainAxisSpacing:10,crossAxisSpacing:10,childAspectRatio:1.35,children:[
      Feature(icon:Icons.query_stats,title:'Market Intelligence',desc:'Tren dan indikator pasar',tap:()=>onGo(2)),
      Feature(icon:Icons.account_balance_wallet,title:'Portfolio',desc:'Pantau aset Anda',tap:()=>onGo(3)),
      Feature(icon:Icons.auto_awesome,title:'FINVORA AI',desc:'Asisten finansial',tap:()=>onGo(4)),
      Feature(icon:Icons.health_and_safety,title:'Kesehatan Bisnis',desc:'Analisis usaha',tap:()=>onGo(5)),
      Feature(icon:Icons.tune,title:'Simulasi Keputusan',desc:'Uji skenario',tap:()=>onGo(6)),
      Feature(icon:Icons.school,title:'FINVORA Academy',desc:'Belajar keuangan',tap:()=>onGo(7)),
    ]);}),
    const Disclaimer(),
  ])));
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

class MarketPage extends StatelessWidget {
  const MarketPage({super.key});
  @override Widget build(BuildContext context)=>Frame(title:'Market Intelligence',subtitle:'Wawasan pasar dan indikator ekonomi.',child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Wrap(spacing:10,runSpacing:10,children:const[
      MarketStat(name:'IHSG',value:'7.245,18',change:'+0,82%'),
      MarketStat(name:'USD / IDR',value:'Rp 16.250',change:'+0,12%'),
      MarketStat(name:'GOLD SPOT',value:'2.345,60',change:'+1,24%'),
    ]),
    const SizedBox(height:20),const Text('Market overview',style:TextStyle(fontWeight:FontWeight.bold,fontSize:17)),const SizedBox(height:10),
    Card(child:Padding(padding:const EdgeInsets.all(17),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      const Text('Indeks pasar • ilustrasi',style:TextStyle(fontWeight:FontWeight.w600)),const SizedBox(height:15),
      SizedBox(height:145,child:CustomPaint(painter:LinePainter(),child:const SizedBox.expand())),
      const Text('Grafik dan angka adalah data contoh, bukan harga real-time.',style:TextStyle(fontSize:10,color:Colors.grey)),
    ]))),
    const SizedBox(height:20),const Text('Watchlist',style:TextStyle(fontWeight:FontWeight.bold,fontSize:17)),
    const Watch(name:'Indeks Saham',symbol:'IDX Composite',price:'7.245,18',change:'+0,82%'),
    const Watch(name:'Emas',symbol:'Gold Spot',price:'2.345,60',change:'+1,24%'),
    const Watch(name:'Nilai Tukar',symbol:'USD / IDR',price:'16.250',change:'−0,12%'),const Disclaimer(),
  ]));
}
class MarketStat extends StatelessWidget {
  final String name,value,change;const MarketStat({super.key,required this.name,required this.value,required this.change});
  @override Widget build(BuildContext context)=>SizedBox(width:MediaQuery.sizeOf(context).width<600?double.infinity:215,child:Card(child:Padding(padding:const EdgeInsets.all(15),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Text(name,style:const TextStyle(color:Colors.grey,fontSize:11)),const SizedBox(height:7),Text(value,style:const TextStyle(fontSize:21,fontWeight:FontWeight.w800)),Text(change,style:const TextStyle(color:mint,fontWeight:FontWeight.bold,fontSize:11)),
  ]))));
}
class Watch extends StatelessWidget {
  final String name,symbol,price,change;const Watch({super.key,required this.name,required this.symbol,required this.price,required this.change});
  @override Widget build(BuildContext context)=>Card(child:ListTile(leading:const CircleAvatar(backgroundColor:Color(0x2242D6A0),child:Icon(Icons.show_chart,color:mint)),title:Text(name,style:const TextStyle(fontWeight:FontWeight.bold)),subtitle:Text(symbol),trailing:Column(mainAxisAlignment:MainAxisAlignment.center,crossAxisAlignment:CrossAxisAlignment.end,children:[Text(price,style:const TextStyle(fontWeight:FontWeight.bold)),Text(change,style:const TextStyle(color:mint,fontSize:11))])));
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
  @override Widget build(BuildContext context)=>AnimatedBuilder(animation:DemoLedger.instance,builder:(context,_)=>Frame(title:'Portfolio',subtitle:'Pantau aset dan alokasi portofolio.',child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Card(child:Padding(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      const Text('TOTAL PORTFOLIO VALUE',style:TextStyle(fontSize:10,color:Colors.grey,letterSpacing:1)),const SizedBox(height:8),
      const Text(rupiah(DemoLedger.instance.netWorth),style:TextStyle(fontSize:29,fontWeight:FontWeight.w900)),const Text('Laba bersih simulasi: '+rupiah(DemoLedger.instance.profit),style:TextStyle(color:mint,fontWeight:FontWeight.bold,fontSize:12)),
    ]))),
    const SizedBox(height:18),const Text('Asset allocation',style:TextStyle(fontWeight:FontWeight.bold,fontSize:17)),const SizedBox(height:10),
    const Allocation(name:'Reksa dana',amount:'Rp 52,5 jt',percent:42,color:mint),
    const Allocation(name:'Saham',amount:'Rp 35 jt',percent:28,color:Color(0xFF7FA8FF)),
    const Allocation(name:'Deposito',amount:'Rp 25 jt',percent:20,color:Color(0xFFFFB45C)),
    const Allocation(name:'Kas',amount:'Rp 12,5 jt',percent:10,color:Color(0xFFB78BFA)),
    const SizedBox(height:15),const Text('My assets',style:TextStyle(fontWeight:FontWeight.bold,fontSize:17)),
    const Watch(name:'Reksa Dana Pasar Uang',symbol:'RDPU • contoh aset',price:'Rp 52,5 jt',change:'42%'),
    const Watch(name:'Saham Indonesia',symbol:'Equity • contoh aset',price:'Rp 35 jt',change:'28%'),
    const Watch(name:'Deposito Berjangka',symbol:'Fixed income • contoh aset',price:'Rp 25 jt',change:'20%'),const Disclaimer(),
  ])));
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
  final input=TextEditingController();final messages=<String>['Halo! Saya FINVORA AI. Saya dapat membantu menjelaskan konsep keuangan, anggaran, dan skenario bisnis.'];
  @override void dispose(){input.dispose();super.dispose();}
  void send(){final s=input.text.trim();if(s.isEmpty)return;setState((){messages.add('Anda: '+s);messages.add('FINVORA AI • ANALISIS DEMO: Saldo tersedia '+rupiah(DemoLedger.instance.balance)+'. Total pendapatan '+rupiah(DemoLedger.instance.income)+', pengeluaran '+rupiah(DemoLedger.instance.expense)+', dan laba/rugi '+rupiah(DemoLedger.instance.profit)+'. '+(DemoLedger.instance.profit>=0?'Saat ini simulasi mencatat surplus. Pantau biaya dan pertahankan arus kas positif.':'Saat ini simulasi mencatat defisit. Evaluasi pengeluaran dan tingkatkan pendapatan.')+' Analisis ini memakai perhitungan lokal, bukan AI online.' );input.clear();});}
  @override Widget build(BuildContext context)=>Frame(title:'FINVORA AI',subtitle:'Asisten untuk memahami konsep dan keputusan finansial.',child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Card(child:Padding(padding:const EdgeInsets.all(17),child:Column(children:[
      const Row(children:[CircleAvatar(backgroundColor:Color(0x2242D6A0),child:Icon(Icons.auto_awesome,color:mint)),SizedBox(width:10),Text('FINVORA Assistant',style:TextStyle(fontWeight:FontWeight.bold)),Spacer(),Chip(label:Text('DEMO'))]),
      const SizedBox(height:12),for(final m in messages)Container(width:double.infinity,margin:const EdgeInsets.only(bottom:8),padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:Theme.of(context).scaffoldBackgroundColor,borderRadius:BorderRadius.circular(13)),child:Text(m,style:const TextStyle(fontSize:13))),
      Row(children:[Expanded(child:TextField(controller:input,onSubmitted:(_)=>send(),decoration:const InputDecoration(hintText:'Tanyakan tentang keuangan...',border:OutlineInputBorder(),isDense:true))),const SizedBox(width:8),IconButton.filled(onPressed:send,icon:const Icon(Icons.send))]),
    ]))),
    const SizedBox(height:14),const Text('Contoh pertanyaan',style:TextStyle(fontWeight:FontWeight.bold)),
    Wrap(spacing:8,children:['Cara membuat anggaran','Apa itu arus kas?','Jelaskan diversifikasi'].map((s)=>ActionChip(label:Text(s),onPressed:()=>setState(()=>input.text=s))).toList()),
    const Disclaimer(),
  ]));
}

class BusinessPage extends StatelessWidget {
  const BusinessPage({super.key});
  @override Widget build(BuildContext context)=>AnimatedBuilder(animation:DemoLedger.instance,builder:(context,_)=>Frame(title:'Kesehatan Bisnis',subtitle:'Indikator sederhana untuk memahami kondisi usaha.',child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Card(child:ListTile(leading:const CircleAvatar(backgroundColor:Color(0x2242D6A0),child:Icon(Icons.health_and_safety,color:mint)),title:const Text('Business Health Score',style:TextStyle(fontWeight:FontWeight.bold)),subtitle:Text(DemoLedger.instance.profit>=0?'Kondisi simulasi: surplus':'Kondisi simulasi: defisit'),trailing:const Text('82/100',style:TextStyle(fontSize:22,fontWeight:FontWeight.w900,color:mint)))),
    const SizedBox(height:15),const Health(name:'Likuiditas',status:'Baik',detail:'Contoh rasio lancar 2,1x',value:.82,color:mint),
    const Health(name:'Profitabilitas',status:DemoLedger.instance.profit>=0?'Positif':'Negatif',detail:'Laba bersih: '+rupiah(DemoLedger.instance.profit),value:(DemoLedger.instance.income==0?0.0:(DemoLedger.instance.profit/DemoLedger.instance.income).clamp(0.0,1.0)),color:Color(0xFF7FA8FF)),
    const Health(name:'Efisiensi biaya',status:'Perlu dipantau',detail:'Biaya operasional 62% dari pendapatan',value:.55,color:Color(0xFFFFB45C)),
    const Health(name:'Pertumbuhan',status:'Positif',detail:'Pertumbuhan penjualan 12%',value:.74,color:mint),
    const SizedBox(height:12),const InfoBox(title:'Insight dari transaksi demo',body:DemoLedger.instance.transactions.isEmpty?'Mulai catat pembelian dan penjualan. Analisis akan berubah mengikuti transaksi Anda.':(DemoLedger.instance.profit>=0?'Bisnis simulasi mencatat surplus '+rupiah(DemoLedger.instance.profit)+'. Pantau biaya dan pertahankan arus kas positif.':'Bisnis simulasi mengalami defisit '+rupiah(-DemoLedger.instance.profit)+'. Evaluasi pengeluaran dan tingkatkan pendapatan.')),
    const Disclaimer(),
  ])));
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

class SimulatorPage extends StatefulWidget {
  const SimulatorPage({super.key});@override State<SimulatorPage> createState()=>_SimulatorPageState();
}
class _SimulatorPageState extends State<SimulatorPage>{
  double income=10,expense=6,saving=20;
  @override Widget build(BuildContext context){
    final remainder=income*(1-saving/100)-expense;
    return Frame(title:'Simulasi Keputusan',subtitle:'Ubah asumsi untuk melihat dampaknya pada anggaran.',child:Column(children:[
      Card(child:Padding(padding:const EdgeInsets.all(17),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const Text('Atur skenario bulanan',style:TextStyle(fontWeight:FontWeight.bold,fontSize:17)),
        slider('Pemasukan',income,1,50,(v)=>setState(()=>income=v),'Rp '+income.toStringAsFixed(1)+' jt'),
        slider('Pengeluaran',expense,0,40,(v)=>setState(()=>expense=v),'Rp '+expense.toStringAsFixed(1)+' jt'),
        slider('Target tabungan',saving,0,60,(v)=>setState(()=>saving=v),saving.toStringAsFixed(0)+'%'),
      ]))),
      const SizedBox(height:14),Card(child:Padding(padding:const EdgeInsets.all(19),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const Text('HASIL SIMULASI',style:TextStyle(fontSize:10,color:Colors.grey,letterSpacing:1)),
        Text('Rp '+remainder.toStringAsFixed(2)+' jt',style:TextStyle(fontSize:30,fontWeight:FontWeight.w900,color:remainder>=0?mint:Colors.orange)),
        Text(remainder>=0?'Sisa dana setelah alokasi tabungan.':'Pengeluaran melebihi dana setelah alokasi tabungan.',style:const TextStyle(fontSize:12)),
        Text('Alokasi tabungan: Rp '+(income*saving/100).toStringAsFixed(2)+' jt',style:const TextStyle(fontSize:12,color:Colors.grey)),
      ]))),const Disclaimer(),
    ]));
  }
  Widget slider(String title,double value,double min,double max,ValueChanged<double> change,String display)=>Column(children:[
    Row(children:[Expanded(child:Text(title,style:const TextStyle(fontWeight:FontWeight.w600))),Text(display,style:const TextStyle(color:mint,fontWeight:FontWeight.bold))]),
    Slider(value:value,min:min,max:max,onChanged:change),
  ]);
}

class AcademyPage extends StatelessWidget {
  const AcademyPage({super.key});
  @override Widget build(BuildContext context)=>Frame(title:'FINVORA Academy',subtitle:'Materi singkat untuk membangun pemahaman finansial.',child:Column(children:const[
    Course(icon:Icons.account_balance_wallet_outlined,category:'DASAR KEUANGAN',title:'Membangun anggaran pribadi',body:'Pahami pemasukan, pengeluaran, dana darurat, dan tujuan keuangan.',duration:'8 menit • Pemula'),
    Course(icon:Icons.show_chart,category:'PASAR & INVESTASI',title:'Mengenal risiko dan imbal hasil',body:'Pelajari risiko, diversifikasi, dan horizon waktu.',duration:'12 menit • Pemula'),
    Course(icon:Icons.business_center_outlined,category:'BISNIS',title:'Dasar arus kas usaha',body:'Bedakan laba dan arus kas untuk membaca kesehatan bisnis.',duration:'10 menit • Menengah'),
    Course(icon:Icons.public,category:'EKONOMI',title:'Memahami inflasi',body:'Kenali dampak perubahan harga terhadap daya beli.',duration:'7 menit • Pemula'),
  ]));
}
class Course extends StatelessWidget {
  final IconData icon;final String category,title,body,duration;
  const Course({super.key,required this.icon,required this.category,required this.title,required this.body,required this.duration});
  @override Widget build(BuildContext context)=>Card(child:Padding(padding:const EdgeInsets.all(15),child:Row(children:[
    CircleAvatar(backgroundColor:const Color(0x2242D6A0),child:Icon(icon,color:mint)),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Text(category,style:const TextStyle(color:mint,fontSize:9,fontWeight:FontWeight.bold,letterSpacing:1)),Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),Text(body,style:const TextStyle(fontSize:11,color:Colors.grey)),Text(duration,style:const TextStyle(fontSize:10,color:Colors.grey)),
    ])),const Icon(Icons.chevron_right),
  ])));
}

class ProfilePage extends StatelessWidget {
  final bool dark;final String language;final VoidCallback onTheme;final ValueChanged<String> onLanguage;
  const ProfilePage({super.key,required this.dark,required this.language,required this.onTheme,required this.onLanguage});
  @override Widget build(BuildContext context)=>Frame(title:'Profil & Pengaturan',subtitle:'Atur pengalaman penggunaan FINVORA.',child:Column(children:[
    const Card(child:ListTile(leading:CircleAvatar(backgroundColor:Color(0x2242D6A0),child:Icon(Icons.person_outline,color:mint)),title:Text('Pengguna FINVORA',style:TextStyle(fontWeight:FontWeight.bold)),subtitle:Text('Personal workspace'),trailing:Chip(label:Text('DEMO')))),
    Card(child:Column(children:[
      SwitchListTile(value:dark,onChanged:(_)=>onTheme(),secondary:const Icon(Icons.dark_mode_outlined),title:const Text('Mode gelap'),subtitle:const Text('Sesuaikan tampilan aplikasi')),
      const Divider(height:1),
      ListTile(leading:const Icon(Icons.language),title:const Text('Bahasa'),subtitle:Text(language),trailing:DropdownButton<String>(value:language,underline:const SizedBox(),items:const ['Indonesia','English','中文','日本語','한국어','Deutsch','Français'].map((v)=>DropdownMenuItem(value:v,child:Text(v))).toList(),onChanged:(v){if(v!=null)onLanguage(v);})),
      const Divider(height:1),const ListTile(leading:Icon(Icons.security_outlined),title:Text('Keamanan & privasi'),subtitle:Text('Pengaturan keamanan (demo)')),
      const ListTile(leading:Icon(Icons.help_outline),title:Text('Pusat bantuan'),subtitle:Text('Panduan penggunaan FINVORA')),
      const ListTile(leading:Icon(Icons.info_outline),title:Text('Tentang FINVORA'),subtitle:Text('Financial Intelligence Platform')),
    ])),const Disclaimer(),
  ]));
}
class Disclaimer extends StatelessWidget {
  const Disclaimer({super.key});
  @override Widget build(BuildContext context)=>const Padding(padding:EdgeInsets.symmetric(vertical:16),child:Text('Catatan: angka dan grafik pada versi ini adalah data simulasi, bukan data pasar real-time atau rekomendasi investasi.',style:TextStyle(fontSize:10,color:Colors.grey,height:1.5)));
}
