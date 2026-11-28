import 'package:flutter/material.dart';

void main() => runApp(const HouseOfBridalApp());

const blush = Color(0xFFF7E7EC);
const rose = Color(0xFFB94F70);
const ink = Color(0xFF33252B);
const muted = Color(0xFF8E7C83);
const canvas = Color(0xFFFFFAFB);

class HouseOfBridalApp extends StatelessWidget {
  const HouseOfBridalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'House of Bridal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        colorScheme: ColorScheme.fromSeed(seedColor: rose, surface: canvas),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(backgroundColor: canvas, foregroundColor: ink),
      ),
      home: const HomeShell(),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int selected = 0;
  final pages = const [
    DashboardPage(),
    SimplePage(title: 'Inventory', subtitle: 'Manage lehengas, outfits and accessories', icon: Icons.checkroom_rounded),
    SimplePage(title: 'Bookings', subtitle: 'Track reservations, pickup and returns', icon: Icons.calendar_month_rounded),
    SimplePage(title: 'Customers', subtitle: 'Customer profiles and rental history', icon: Icons.people_alt_rounded),
    SimplePage(title: 'Accounts', subtitle: 'Payments, expenses and business reports', icon: Icons.account_balance_wallet_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: pages[selected]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (value) => setState(() => selected = value),
        backgroundColor: Colors.white,
        indicatorColor: blush,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.checkroom_outlined), label: 'Stock'),
          NavigationDestination(icon: Icon(Icons.event_available_outlined), label: 'Bookings'),
          NavigationDestination(icon: Icon(Icons.people_outline), label: 'Clients'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Accounts'),
        ],
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Row(children: [
          Container(width: 46, height: 46, decoration: BoxDecoration(color: blush, borderRadius: BorderRadius.circular(15)), child: const Icon(Icons.spa_rounded, color: rose, size: 26)),
          const SizedBox(width: 12),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('HOUSE OF BRIDAL', style: TextStyle(fontSize: 12, letterSpacing: 2.0, color: rose, fontWeight: FontWeight.w800)),
            SizedBox(height: 3),
            Text('Your business at a glance', style: TextStyle(color: muted, fontSize: 12)),
          ])),
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded, color: ink)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.settings_outlined, color: ink)),
        ]),
        const SizedBox(height: 26),
        const Text('Good day!', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w800, color: ink)),
        const SizedBox(height: 5),
        const Text('Here’s what’s happening in your store.', style: TextStyle(color: muted, fontSize: 14)),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFFB94F70), Color(0xFF8F3858)], begin: Alignment.topLeft, end: Alignment.bottomRight),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: rose.withValues(alpha: .20), blurRadius: 20, offset: const Offset(0, 9))],
          ),
          child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('TODAY’S OVERVIEW', style: TextStyle(color: Colors.white70, fontSize: 11, letterSpacing: 1.5, fontWeight: FontWeight.w700)),
            SizedBox(height: 12),
            Text('₹ 0', style: TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w800)),
            Text('Revenue recorded today', style: TextStyle(color: Colors.white70, fontSize: 13)),
            SizedBox(height: 18),
            Row(children: [
              Expanded(child: _HeroMetric(label: 'Bookings', value: '0')),
              Expanded(child: _HeroMetric(label: 'Pending', value: '₹ 0')),
              Expanded(child: _HeroMetric(label: 'Returns', value: '0')),
            ]),
          ]),
        ),
        const SizedBox(height: 24),
        const _SectionHeading(title: 'Quick actions', action: 'View all'),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 2.35,
          children: const [
            _ActionTile(icon: Icons.add_box_outlined, title: 'Add outfit'),
            _ActionTile(icon: Icons.add_circle_outline, title: 'New booking'),
            _ActionTile(icon: Icons.person_add_alt_1_outlined, title: 'Add customer'),
            _ActionTile(icon: Icons.point_of_sale_outlined, title: 'Create bill'),
          ],
        ),
        const SizedBox(height: 24),
        const _SectionHeading(title: 'Today’s schedule', action: 'Calendar'),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFFF1E5E9))),
          child: const Row(children: [
            Icon(Icons.event_busy_rounded, color: rose, size: 28),
            SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Nothing scheduled yet', style: TextStyle(color: ink, fontWeight: FontWeight.w700)),
              SizedBox(height: 4),
              Text('Your pickups and returns will appear here.', style: TextStyle(color: muted, fontSize: 12)),
            ])),
          ]),
        ),
      ],
    );
  }
}

class _HeroMetric extends StatelessWidget {
  final String label, value;
  const _HeroMetric({required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 18)),
    const SizedBox(height: 3),
    Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
  ]);
}

class _SectionHeading extends StatelessWidget {
  final String title, action;
  const _SectionHeading({required this.title, required this.action});
  @override
  Widget build(BuildContext context) => Row(children: [
    Expanded(child: Text(title, style: const TextStyle(fontSize: 17, color: ink, fontWeight: FontWeight.w800))),
    Text(action, style: const TextStyle(color: rose, fontSize: 12, fontWeight: FontWeight.w700)),
  ]);
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  const _ActionTile({required this.icon, required this.title});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 13),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFF1E5E9))),
    child: Row(children: [
      Container(width: 34, height: 34, decoration: BoxDecoration(color: blush, borderRadius: BorderRadius.circular(11)), child: Icon(icon, color: rose, size: 19)),
      const SizedBox(width: 9),
      Expanded(child: Text(title, style: const TextStyle(color: ink, fontWeight: FontWeight.w700, fontSize: 12))),
    ]),
  );
}

class SimplePage extends StatelessWidget {
  final String title, subtitle;
  final IconData icon;
  const SimplePage({super.key, required this.title, required this.subtitle, required this.icon});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 76, height: 76, decoration: BoxDecoration(color: blush, borderRadius: BorderRadius.circular(24)), child: Icon(icon, color: rose, size: 36)),
        const SizedBox(height: 18),
        Text(title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: ink)),
        const SizedBox(height: 8),
        Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: muted)),
        const SizedBox(height: 18),
        const Text('Module foundation — features are being built in stages.', textAlign: TextAlign.center, style: TextStyle(color: rose, fontSize: 12, fontWeight: FontWeight.w600)),
      ]),
    ),
  );
}
