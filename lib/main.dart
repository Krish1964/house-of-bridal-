import 'package:flutter/material.dart';

void main() => runApp(const HouseOfBridalApp());

abstract final class BridalColors {
  static const rose = Color(0xFFAD526F);
  static const roseDark = Color(0xFF78374F);
  static const blush = Color(0xFFF7E9ED);
  static const background = Color(0xFFFFFAFB);
  static const ink = Color(0xFF30252A);
  static const muted = Color(0xFF887A80);
  static const line = Color(0xFFF0E4E8);
  static const white = Colors.white;
}

class HouseOfBridalApp extends StatelessWidget {
  const HouseOfBridalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'House of Bridal',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: BridalColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: BridalColors.rose,
          surface: BridalColors.background,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: BridalColors.background,
          foregroundColor: BridalColors.ink,
          elevation: 0,
          centerTitle: false,
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: BridalColors.white,
          indicatorColor: BridalColors.blush,
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => TextStyle(
              fontSize: 11,
              fontWeight: states.contains(WidgetState.selected)
                  ? FontWeight.w700
                  : FontWeight.w500,
              color: states.contains(WidgetState.selected)
                  ? BridalColors.rose
                  : BridalColors.muted,
            ),
          ),
        ),
      ),
      home: const BridalHomeShell(),
    );
  }
}

class BridalHomeShell extends StatefulWidget {
  const BridalHomeShell({super.key});

  @override
  State<BridalHomeShell> createState() => _BridalHomeShellState();
}

class _BridalHomeShellState extends State<BridalHomeShell> {
  int _selectedIndex = 0;

  static const _destinations = [
    _Destination('Home', Icons.grid_view_rounded, Icons.grid_view_outlined),
    _Destination('Stock', Icons.checkroom_rounded, Icons.checkroom_outlined),
    _Destination('Bookings', Icons.calendar_month_rounded, Icons.calendar_month_outlined),
    _Destination('Clients', Icons.people_alt_rounded, Icons.people_alt_outlined),
    _Destination('Accounts', Icons.account_balance_wallet_rounded, Icons.account_balance_wallet_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      const DashboardScreen(),
      const ModuleScreen(
        title: 'Inventory',
        subtitle: 'Your complete bridal collection',
        icon: Icons.checkroom_rounded,
        detail: 'Add outfit photos, rental prices, sizes, colours and availability.',
      ),
      const ModuleScreen(
        title: 'Bookings',
        subtitle: 'Reservations, pickups and returns',
        icon: Icons.calendar_month_rounded,
        detail: 'Manage booking dates, customer details, advances and return reminders.',
      ),
      const ModuleScreen(
        title: 'Customers',
        subtitle: 'Every customer in one place',
        icon: Icons.people_alt_rounded,
        detail: 'Keep contact details, measurements, preferences and rental history.',
      ),
      const ModuleScreen(
        title: 'Accounts',
        subtitle: 'Know how your business is doing',
        icon: Icons.account_balance_wallet_rounded,
        detail: 'Track income, expenses, pending balances and business reports.',
      ),
    ];

    return Scaffold(
      body: SafeArea(child: IndexedStack(index: _selectedIndex, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: [
          for (final item in _destinations)
            NavigationDestination(
              icon: Icon(item.unselectedIcon),
              selectedIcon: Icon(item.selectedIcon),
              label: item.label,
            ),
        ],
      ),
    );
  }
}

class _Destination {
  final String label;
  final IconData selectedIcon;
  final IconData unselectedIcon;
  const _Destination(this.label, this.selectedIcon, this.unselectedIcon);
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
      children: [
        Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: BridalColors.blush,
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(Icons.diamond_rounded, color: BridalColors.rose),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'HOUSE OF BRIDAL',
                    style: TextStyle(
                      color: BridalColors.rose,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.6,
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Business management',
                    style: TextStyle(color: BridalColors.muted, fontSize: 12),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Notifications',
              onPressed: () {},
              icon: const Icon(Icons.notifications_none_rounded),
            ),
            IconButton(
              tooltip: 'Settings',
              onPressed: () {},
              icon: const Icon(Icons.settings_outlined),
            ),
          ],
        ),
        const SizedBox(height: 28),
        const Text(
          'Dashboard',
          style: TextStyle(
            color: BridalColors.ink,
            fontSize: 27,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 5),
        const Text(
          'A clear view of your bridal rental business.',
          style: TextStyle(color: BridalColors.muted, fontSize: 13),
        ),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [BridalColors.rose, BridalColors.roseDark],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "TODAY'S REVENUE",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 10),
              Text(
                '₹ 0',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 18),
              Row(
                children: [
                  Expanded(child: _HeroValue(label: 'Bookings', value: '0')),
                  Expanded(child: _HeroValue(label: 'Pending', value: '₹ 0')),
                  Expanded(child: _HeroValue(label: 'Returns', value: '0')),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const _SectionTitle(title: 'Quick actions'),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 2.25,
          children: const [
            _QuickAction(icon: Icons.add_box_outlined, title: 'Add outfit'),
            _QuickAction(icon: Icons.event_available_outlined, title: 'New booking'),
            _QuickAction(icon: Icons.person_add_alt_1_outlined, title: 'Add customer'),
            _QuickAction(icon: Icons.receipt_long_outlined, title: 'Create bill'),
          ],
        ),
        const SizedBox(height: 25),
        const _SectionTitle(title: "Today's schedule"),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: BridalColors.white,
            border: Border.all(color: BridalColors.line),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            children: [
              Icon(Icons.event_note_rounded, color: BridalColors.rose, size: 28),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'No bookings added yet',
                      style: TextStyle(
                        color: BridalColors.ink,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Upcoming pickups and returns will show here.',
                      style: TextStyle(color: BridalColors.muted, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeroValue extends StatelessWidget {
  final String label;
  final String value;
  const _HeroValue({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
        ],
      );
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) => Text(
        title,
        style: const TextStyle(
          color: BridalColors.ink,
          fontSize: 17,
          fontWeight: FontWeight.w800,
        ),
      );
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String title;
  const _QuickAction({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 13),
        decoration: BoxDecoration(
          color: BridalColors.white,
          border: Border.all(color: BridalColors.line),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: BridalColors.blush,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(icon, color: BridalColors.rose, size: 19),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: BridalColors.ink,
                  fontWeight: FontWeight.w700,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      );
}

class ModuleScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final String detail;
  final IconData icon;

  const ModuleScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.detail,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 78,
                height: 78,
                decoration: BoxDecoration(
                  color: BridalColors.blush,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Icon(icon, color: BridalColors.rose, size: 37),
              ),
              const SizedBox(height: 18),
              Text(
                title,
                style: const TextStyle(
                  color: BridalColors.ink,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                subtitle,
                style: const TextStyle(color: BridalColors.muted),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                detail,
                style: const TextStyle(color: BridalColors.muted, fontSize: 13),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
}
