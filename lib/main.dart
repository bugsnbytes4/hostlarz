import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  runApp(const HostelHelperApp());
}

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  bool get isDark => _themeMode == ThemeMode.dark;
}

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = true; // For demo, start as logged in

  bool get isLoggedIn => _isLoggedIn;

  void login() {
    if (_isLoggedIn) return;
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    if (!_isLoggedIn) return;
    _isLoggedIn = false;
    notifyListeners();
  }
}

class HostelHelperApp extends StatelessWidget {
  const HostelHelperApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, _) {
          return MaterialApp(
            title: 'Hostel Helper',
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
              useMaterial3: true,
            ),
            darkTheme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: Colors.indigo,
                brightness: Brightness.dark,
              ),
              useMaterial3: true,
            ),
            themeMode: themeProvider.themeMode,
            home: Consumer<AuthProvider>(
              builder: (context, auth, _) {
                return auth.isLoggedIn
                    ? const RootScaffold()
                    : const LoginPage();
              },
            ),
          );
        },
      ),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.login),
          label: const Text('Login'),
          onPressed: () {
            context.read<AuthProvider>().login();
          },
        ),
      ),
    );
  }
}

class RootScaffold extends StatefulWidget {
  const RootScaffold({Key? key}) : super(key: key);

  @override
  State<RootScaffold> createState() => _RootScaffoldState();
}

class _RootScaffoldState extends State<RootScaffold> {
  int _currentIndex = 0; // 0: Dashboard, 1..6: tabs

  final List<_TabInfo> _tabs = const [
    _TabInfo(label: 'Dashboard', icon: Icons.dashboard_outlined),
    _TabInfo(label: 'Mess', icon: Icons.restaurant),
    _TabInfo(label: 'Laundry', icon: Icons.local_laundry_service),
    _TabInfo(label: 'Complaints', icon: Icons.warning_amber_outlined),
    _TabInfo(label: 'Roommate', icon: Icons.people_alt_outlined),
    _TabInfo(label: 'Ledger', icon: Icons.account_balance_wallet_outlined),
    _TabInfo(label: 'Leave', icon: Icons.calendar_today),
  ];

  @override
  Widget build(BuildContext context) {
    final currentTab = _tabs[_currentIndex];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hostel Helper'),
        actions: [
          IconButton(
            tooltip: 'About',
            icon: const Icon(Icons.info_outline),
            onPressed: () async {
              await _showAbout(context);
            },
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          const DashboardGrid(),
          const MessPage(),
          const LaundryPage(),
          const ComplaintsPage(),
          const RoommatePage(),
          const LedgerPage(),
          const LeavePage(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        destinations: _tabs
            .map(
              (t) => NavigationDestination(
                icon: Icon(t.icon),
                label: t.label,
              ),
            )
            .toList(),
      ),
    );
  }

  Future<void> _showAbout(BuildContext context) async {
    final themeProvider = context.read<ThemeProvider>();
    final packageInfo = await PackageInfo.fromPlatform();

    if (!mounted) return;
    // ignore: use_build_context_synchronously
    await showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.info_outline),
                  const SizedBox(width: 8),
                  const Text(
                    'About',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                  Text('v${packageInfo.version}+${packageInfo.buildNumber}'),
                ],
              ),
              const SizedBox(height: 12),
              const Text('Hostel Helper'),
              const SizedBox(height: 4),
              const Text('Developer: Your Name',
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 8),
              const Text('Appearance',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.brightness_6_outlined),
                  const SizedBox(width: 12),
                  const Expanded(child: Text('Dark Mode')),
                  Switch(
                    value: themeProvider.isDark,
                    onChanged: (isDark) {
                      themeProvider.setThemeMode(
                          isDark ? ThemeMode.dark : ThemeMode.light);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(
                      value: ThemeMode.system,
                      icon: Icon(Icons.phone_android),
                      label: Text('System')),
                  ButtonSegment(
                      value: ThemeMode.light,
                      icon: Icon(Icons.light_mode_outlined),
                      label: Text('Light')),
                  ButtonSegment(
                      value: ThemeMode.dark,
                      icon: Icon(Icons.dark_mode_outlined),
                      label: Text('Dark')),
                ],
                selected: {themeProvider.themeMode},
                onSelectionChanged: (selection) {
                  final mode = selection.first;
                  themeProvider.setThemeMode(mode);
                },
              ),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 8),
              const Text('Account',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: FilledButton.tonalIcon(
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout'),
                  onPressed: () {
                    Navigator.of(context).pop();
                    context.read<AuthProvider>().logout();
                  },
                ),
              ),
              const SizedBox(height: 8),
              SafeArea(top: false, child: Container()),
            ],
          ),
        );
      },
    );
  }
}

class DashboardGrid extends StatelessWidget {
  const DashboardGrid({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cards = [
      _DashboardCard('Mess', Icons.restaurant,
          () => _open(context, const MessDetailsPage())),
      _DashboardCard('Laundry', Icons.local_laundry_service,
          () => _open(context, const LaundryDetailsPage())),
      _DashboardCard('Complaints', Icons.warning_amber_outlined,
          () => _open(context, const ComplaintsDetailsPage())),
      _DashboardCard('Roommate', Icons.people_alt_outlined,
          () => _open(context, const RoommateDetailsPage())),
      _DashboardCard('Ledger', Icons.account_balance_wallet_outlined,
          () => _open(context, const LedgerDetailsPage())),
      _DashboardCard('Leave', Icons.calendar_today,
          () => _open(context, const LeaveDetailsPage())),
    ];

    return Padding(
      padding: const EdgeInsets.all(12),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.1,
        ),
        itemCount: cards.length,
        itemBuilder: (context, index) {
          final c = cards[index];
          return _ActionCard(title: c.title, icon: c.icon, onTap: c.onTap);
        },
      ),
    );
  }

  static void _open(BuildContext context, Widget page) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => page),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionCard(
      {Key? key, required this.title, required this.icon, required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 36),
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabInfo {
  final String label;
  final IconData icon;
  const _TabInfo({required this.label, required this.icon});
}

// Tab pages (simple placeholders)
class MessPage extends StatelessWidget {
  const MessPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const _SimpleCenter(title: 'Mess');
}

class LaundryPage extends StatelessWidget {
  const LaundryPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const _SimpleCenter(title: 'Laundry');
}

class ComplaintsPage extends StatelessWidget {
  const ComplaintsPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) =>
      const _SimpleCenter(title: 'Complaints');
}

class RoommatePage extends StatelessWidget {
  const RoommatePage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const _SimpleCenter(title: 'Roommate');
}

class LedgerPage extends StatelessWidget {
  const LedgerPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const _SimpleCenter(title: 'Ledger');
}

class LeavePage extends StatelessWidget {
  const LeavePage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const _SimpleCenter(title: 'Leave');
}

// Details pages when tapping cards (separate routes as requested)
class MessDetailsPage extends StatelessWidget {
  const MessDetailsPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => _DetailsScaffold(title: 'Mess');
}

class LaundryDetailsPage extends StatelessWidget {
  const LaundryDetailsPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => _DetailsScaffold(title: 'Laundry');
}

class ComplaintsDetailsPage extends StatelessWidget {
  const ComplaintsDetailsPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => _DetailsScaffold(title: 'Complaints');
}

class RoommateDetailsPage extends StatelessWidget {
  const RoommateDetailsPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => _DetailsScaffold(title: 'Roommate');
}

class LedgerDetailsPage extends StatelessWidget {
  const LedgerDetailsPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => _DetailsScaffold(title: 'Ledger');
}

class LeaveDetailsPage extends StatelessWidget {
  const LeaveDetailsPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => _DetailsScaffold(title: 'Leave');
}

class _SimpleCenter extends StatelessWidget {
  final String title;
  const _SimpleCenter({Key? key, required this.title}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(title, style: Theme.of(context).textTheme.titleLarge),
    );
  }
}

class _DetailsScaffold extends StatelessWidget {
  final String title;
  const _DetailsScaffold({Key? key, required this.title}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child:
            Text('$title Page', style: Theme.of(context).textTheme.titleLarge),
      ),
    );
  }
}

class _DashboardCard {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  const _DashboardCard(this.title, this.icon, this.onTap);
}
