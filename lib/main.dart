import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'data_store.dart';
import 'invoice_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await BridalStore.instance.init();
  runApp(const HouseOfBridalApp());
}

class HouseOfBridalApp extends StatelessWidget {
  const HouseOfBridalApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'House of Bridal', debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFAD526F)), scaffoldBackgroundColor: const Color(0xFFFFFAFB)),
    home: const BridalHome(),
  );
}

enum Feature { stock, bookings, clients, accounts }

extension FeatureData on Feature {
  String get key => ['stock','bookings','clients','transactions'][index];
  String get title => ['Inventory','Bookings','Customers','Accounts'][index];
  String get empty => ['No outfits yet. Add your first outfit.','No bookings yet. Add a rental or sale booking.','No customers yet. Add a customer profile.','No transactions yet. Record income or expense.'][index];
  List<String> get fields => [
    ['name','category','sku','size','color','price','deposit','status','photoUrl','notes'],
    ['customer','phone','outfit','pickup','return','total','advance','status','notes'],
    ['name','phone','address','measurements','preferences','notes'],
    ['title','type','amount','date','category','paymentMode','notes']
  ][index];
  String label(String f) => ({
    'name':'Name / Outfit name','category':'Category','sku':'SKU / Code','size':'Size','color':'Colour',
    'price':'Rental / Sale price (₹)','deposit':'Security deposit (₹)','status':'Status',
    'photoUrl':'Photo URL','notes':'Notes','customer':'Customer name','phone':'Phone number',
    'outfit':'Outfit / Item','pickup':'Pickup date (YYYY-MM-DD)','return':'Return date (YYYY-MM-DD)',
    'total':'Booking total (₹)','advance':'Advance received (₹)','address':'Address',
    'measurements':'Measurements','preferences':'Preferences','title':'Transaction title',
    'type':'Type (Income / Expense)','amount':'Amount (₹)','date':'Date (YYYY-MM-DD)','paymentMode':'Payment mode'
  })[f] ?? f;
}

class BridalHome extends StatefulWidget {
  const BridalHome({super.key});
  @override
  State<BridalHome> createState() => _BridalHomeState();
}

class _BridalHomeState extends State<BridalHome> {
  int tab = 0;
  int revision = 0;
  void changed() => setState(() => revision++);
  @override
  Widget build(BuildContext context) {
    final store = BridalStore.instance;
    final stock = store.all('stock');
    final bookings = store.all('bookings');
    final clients = store.all('clients');
    final transactions = store.all('transactions');
    final income = transactions.where((e) => (e['type'] ?? '').toString().toLowerCase() == 'income').fold<double>(0,(s,e)=>s+store.number(e['amount']));
    final expenses = transactions.where((e) => (e['type'] ?? '').toString().toLowerCase() == 'expense').fold<double>(0,(s,e)=>s+store.number(e['amount']));
    final pending = bookings.fold<double>(0,(s,e)=>s+store.number(e['total'])-store.number(e['advance']));
    final features = Feature.values;
    return Scaffold(
      appBar: AppBar(title: Text(tab == 0 ? 'HOUSE OF BRIDAL' : features[tab-1].title, style: const TextStyle(fontWeight: FontWeight.w800)), actions: [
        IconButton(tooltip:'Copy backup',icon:const Icon(Icons.backup_outlined),onPressed:() async {
          await Clipboard.setData(ClipboardData(text:const JsonEncoder.withIndent('  ').convert(store.backup())));
          if(context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Backup JSON copied to clipboard. Save it in a safe place.')));
        })
      ]),
      body: tab == 0 ? _dashboard(stock,bookings,clients,income,expenses,pending) : _records(features[tab-1], revision),
      floatingActionButton: tab == 0 ? null : FloatingActionButton.extended(
        backgroundColor: const Color(0xFFAD526F), foregroundColor: Colors.white,
        onPressed:()=>_form(features[tab-1],null), icon:const Icon(Icons.add),
        label:Text(['Add outfit','New booking','Add customer','Add transaction'][tab-1]),
      ),
      bottomNavigationBar: NavigationBar(selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),destinations:const [
        NavigationDestination(icon:Icon(Icons.dashboard_outlined),label:'Home'),
        NavigationDestination(icon:Icon(Icons.checkroom_outlined),label:'Stock'),
        NavigationDestination(icon:Icon(Icons.event_available_outlined),label:'Bookings'),
        NavigationDestination(icon:Icon(Icons.people_outline),label:'Clients'),
        NavigationDestination(icon:Icon(Icons.account_balance_wallet_outlined),label:'Accounts'),
      ]),
    );
  }

  Widget _dashboard(List<Map<String,dynamic>> stock,List<Map<String,dynamic>> bookings,List<Map<String,dynamic>> clients,double income,double expenses,double pending) {
    final today = DateTime.now().toIso8601String().substring(0,10);
    final todayEvents = bookings.where((e)=>e['pickup']==today || e['return']==today).length;
    return ListView(padding:const EdgeInsets.all(18),children:[
      const Text('Business at a glance',style:TextStyle(color:Color(0xFF887A80))),
      const SizedBox(height:18),
      Container(padding:const EdgeInsets.all(20),decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xFFAD526F),Color(0xFF78374F)]),borderRadius:BorderRadius.circular(22)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const Text('OUTSTANDING BOOKING BALANCE',style:TextStyle(color:Colors.white70,fontSize:11,letterSpacing:1)),
        const SizedBox(height:8),Text('₹'+pending.toStringAsFixed(0),style:const TextStyle(color:Colors.white,fontSize:32,fontWeight:FontWeight.w900)),
        const SizedBox(height:16),Row(children:[_hero('Bookings',bookings.length.toString()),_hero('Today events',todayEvents.toString()),_hero('Customers',clients.length.toString())])
      ])),
      const SizedBox(height:16),
      GridView.count(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),crossAxisCount:2,childAspectRatio:1.7,crossAxisSpacing:10,mainAxisSpacing:10,children:[
        _tile('Outfits',stock.length.toString(),Icons.checkroom),
        _tile('Customers',clients.length.toString(),Icons.people),
        _tile('Income','₹'+income.toStringAsFixed(0),Icons.trending_up),
        _tile('Expenses','₹'+expenses.toStringAsFixed(0),Icons.trending_down),
      ]),
      const SizedBox(height:18),const Text('Net recorded income',style:TextStyle(fontWeight:FontWeight.w700)),
      Text('₹'+(income-expenses).toStringAsFixed(2),style:const TextStyle(fontSize:25,fontWeight:FontWeight.w900,color:Color(0xFFAD526F))),
      const SizedBox(height:20),const Text('Quick actions',style:TextStyle(fontSize:18,fontWeight:FontWeight.w800)),
      Wrap(spacing:8,children:[
        ActionChip(label:const Text('Add outfit'),onPressed:()=>setState(()=>tab=1)),
        ActionChip(label:const Text('New booking'),onPressed:()=>setState(()=>tab=2)),
        ActionChip(label:const Text('Add customer'),onPressed:()=>setState(()=>tab=3)),
        ActionChip(label:const Text('Add transaction'),onPressed:()=>setState(()=>tab=4)),
      ]),
      const SizedBox(height:20),const Text('Recent bookings',style:TextStyle(fontSize:18,fontWeight:FontWeight.w800)),
      if(bookings.isEmpty) const Padding(padding:EdgeInsets.all(12),child:Text('No bookings added yet.'))
      else ...bookings.take(5).map((b)=>ListTile(contentPadding:EdgeInsets.zero,leading:const Icon(Icons.event,color:Color(0xFFAD526F)),title:Text((b['customer']??'Customer').toString()+' • '+(b['outfit']??'Item').toString()),subtitle:Text((b['pickup']??'-').toString()+' to '+(b['return']??'-').toString()),trailing:Text('₹'+(b['total']??'0').toString())))
    ]);
  }

  Widget _hero(String label,String value)=>Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(value,style:const TextStyle(color:Colors.white,fontSize:18,fontWeight:FontWeight.w800)),Text(label,style:const TextStyle(color:Colors.white70,fontSize:10))]));
  Widget _tile(String label,String value,IconData icon)=>Container(padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(16),border:Border.all(color:const Color(0xFFF0E4E8))),child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[Icon(icon,color:const Color(0xFFAD526F)),Text(value,style:const TextStyle(fontSize:21,fontWeight:FontWeight.w900)),Text(label,style:const TextStyle(color:Color(0xFF887A80)))]));
  
  Widget _records(Feature feature,int rev) {
    final rows=BridalStore.instance.all(feature.key);
    return ListView(padding:const EdgeInsets.all(16),children:[
      Text(feature.title,style:const TextStyle(fontSize:24,fontWeight:FontWeight.w800)),
      const SizedBox(height:5),
      Text(['Manage outfits, prices, sizes and availability.','Manage pickup dates, returns, payments and invoices.','Store contact details and customer preferences.','Record business income and expenses.'][feature.index],style:const TextStyle(color:Color(0xFF887A80))),
      const SizedBox(height:14),
      if(rows.isEmpty) Padding(padding:const EdgeInsets.all(28),child:Text(feature.empty,textAlign:TextAlign.center))
      else ...rows.map((r)=>Card(color:Colors.white,child:ListTile(
        leading:CircleAvatar(backgroundColor:const Color(0xFFF7E9ED),child:Icon([Icons.checkroom,Icons.event,Icons.person,Icons.currency_rupee][feature.index],color:const Color(0xFFAD526F))),
        title:Text(_heading(feature,r),style:const TextStyle(fontWeight:FontWeight.w700)),
        subtitle:Text(_detail(feature,r)),
        trailing:PopupMenuButton<String>(onSelected:(v)async{
          if(v=='edit') await _form(feature,r);
          if(v=='invoice' && feature==Feature.bookings) await InvoiceService.printBooking(r);
          if(v=='delete'){
            final ok=await showDialog<bool>(context:context,builder:(c)=>AlertDialog(title:const Text('Delete record?'),content:const Text('This cannot be undone.'),actions:[TextButton(onPressed:()=>Navigator.pop(c,false),child:const Text('Cancel')),FilledButton(onPressed:()=>Navigator.pop(c,true),child:const Text('Delete'))]));
            if(ok==true){await BridalStore.instance.remove(feature.key,r['id'].toString());changed();}
          }
        },itemBuilder:(c)=>[const PopupMenuItem(value:'edit',child:Text('Edit')),if(feature==Feature.bookings)const PopupMenuItem(value:'invoice',child:Text('Print invoice')),const PopupMenuItem(value:'delete',child:Text('Delete'))]),
      )))
    ]);
  }

  String _heading(Feature f,Map<String,dynamic> r)=>[
    (r['name']??'Outfit').toString(),
    (r['customer']??'Customer').toString()+' • '+(r['outfit']??'Item').toString(),
    (r['name']??'Customer').toString(),
    (r['title']??'Transaction').toString()
  ][f.index];
  String _detail(Feature f,Map<String,dynamic> r)=>[
    'SKU '+(r['sku']??'-').toString()+' • Size '+(r['size']??'-').toString()+' • ₹'+(r['price']??'0').toString(),
    (r['pickup']??'-').toString()+' → '+(r['return']??'-').toString()+' • Total ₹'+(r['total']??'0').toString()+' • Advance ₹'+(r['advance']??'0').toString(),
    (r['phone']??'-').toString()+' • '+(r['address']??'').toString(),
    (r['type']??'Income').toString()+' • ₹'+(r['amount']??'0').toString()+' • '+(r['date']??'').toString()
  ][f.index];

  Future<void> _form(Feature feature,Map<String,dynamic>? old) async {
    final ctrls=<String,TextEditingController>{};
    for(final f in feature.fields){ctrls[f]=TextEditingController(text:(old?[f]??'').toString());}
    final formKey=GlobalKey<FormState>();
    final ok=await showModalBottomSheet<bool>(context:context,isScrollControlled:true,backgroundColor:const Color(0xFFFFFAFB),builder:(ctx)=>Padding(
      padding:EdgeInsets.fromLTRB(18,18,18,MediaQuery.of(ctx).viewInsets.bottom+18),
      child:SizedBox(height:MediaQuery.of(ctx).size.height*.78,child:Form(key:formKey,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Row(children:[Expanded(child:Text(old==null?'Add '+feature.title:'Edit '+feature.title,style:const TextStyle(fontSize:21,fontWeight:FontWeight.w800))),IconButton(onPressed:()=>Navigator.pop(ctx,false),icon:const Icon(Icons.close))]),
        Expanded(child:ListView(children:feature.fields.map((f)=>Padding(padding:const EdgeInsets.only(bottom:11),child:TextFormField(
          controller:ctrls[f],maxLines:['notes','address','measurements','preferences'].contains(f)?3:1,
          keyboardType:['price','deposit','total','advance','amount'].contains(f)?const TextInputType.numberWithOptions(decimal:true):TextInputType.text,
          decoration:InputDecoration(labelText:feature.label(f)),
          validator:(v){if(['name','customer','outfit','phone','title','amount'].contains(f)&&(v==null||v.trim().isEmpty))return 'Required';if(['price','deposit','total','advance','amount'].contains(f)&&v!=null&&v.isNotEmpty&&double.tryParse(v)==null)return 'Enter a valid amount';return null;}
        ))).toList())),
        SizedBox(width:double.infinity,child:FilledButton(onPressed:()async{
          if(!formKey.currentState!.validate())return;
          final data=<String,dynamic>{for(final e in ctrls.entries)e.key:e.value.text.trim()};
          if(old!=null)data['id']=old['id'];
          if(feature==Feature.bookings){
            final start=DateTime.tryParse(data['pickup']??'');final end=DateTime.tryParse(data['return']??'');
            if(start!=null&&end!=null&&end.isBefore(start)){ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(content:Text('Return date cannot be before pickup date.')));return;}
            final clash=BridalStore.instance.all('bookings').any((b){
              if(b['id']==old?['id']||(b['outfit']??'').toString().toLowerCase()!=data['outfit']!.toLowerCase())return false;
              final a=DateTime.tryParse((b['pickup']??'').toString());final z=DateTime.tryParse((b['return']??'').toString());
              return start!=null&&end!=null&&a!=null&&z!=null&&!end.isBefore(a)&&!start.isAfter(z)&&(b['status']??'').toString().toLowerCase()!='cancelled';
            });
            if(clash){ScaffoldMessenger.of(ctx).showSnackBar(const SnackBar(content:Text('This outfit is already booked for those dates.')));return;}
          }
          if(old==null){await BridalStore.instance.add(feature.key,data);}else{await BridalStore.instance.update(feature.key,data);}
          if(ctx.mounted)Navigator.pop(ctx,true);
        },child:Text(old==null?'Save':'Update')))
      ])))
    ));
    for(final c in ctrls.values){c.dispose();}
    if(ok==true)changed();
  }
}