import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import 'contacts_screen.dart';
import 'dashboard_screen.dart';
import 'guides_screen.dart';
import 'kit_screen.dart';
import 'procedures_screen.dart';
import 'settings_sheet.dart';
import 'sos_quick_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;

  static const _titles = [
    'Disaster Safety Guide',
    'Disaster Guides',
    'Ready Bag Kit',
    'Safety Procedures',
    'Emergency Contacts',
  ];

  void _setTab(int index) {
    if (_currentIndex == index) return;
    setState(() => _currentIndex = index);
  }

  Widget _buildCurrentScreen() {
    return switch (_currentIndex) {
      0 => DashboardScreen(key: const ValueKey('tab_0'), onNavigateTab: _setTab),
      1 => const GuidesScreen(key: ValueKey('tab_1')),
      2 => const KitScreen(key: ValueKey('tab_2')),
      3 => const ProceduresScreen(key: ValueKey('tab_3')),
      _ => const ContactsScreen(key: ValueKey('tab_4')),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(62),
        child: Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF0E1A2B) : AppTheme.white,
            border: Border(
              bottom: BorderSide(
                color: isDark
                    ? const Color(0xFF24344B)
                    : AppTheme.lightGreyBorder,
              ),
            ),
          ),
          child: AppBar(
            title: Row(
              children: [
                if (_currentIndex == 0)
                  Container(
                    padding: const EdgeInsets.all(7),
                    margin: const EdgeInsets.only(right: 10),
                    decoration: BoxDecoration(
                      color: AppTheme.navyPrimary,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: const Icon(
                      Icons.shield_rounded,
                      size: 19,
                      color: AppTheme.white,
                    ),
                  ),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _titles[_currentIndex],
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (_currentIndex == 0)
                        Text(
                          'Emergency Preparedness Hub',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 4),
                child: IconButton.filledTonal(
                  tooltip: 'Quick SOS',
                  style: IconButton.styleFrom(
                    backgroundColor: AppTheme.emergencyRed.withValues(
                      alpha: 0.1,
                    ),
                    foregroundColor: AppTheme.emergencyRed,
                  ),
                  icon: const Icon(Icons.sos_rounded, size: 21),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SosQuickScreen()),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: IconButton(
                  tooltip: 'Settings',
                  icon: const Icon(Icons.tune_rounded),
                  onPressed: () => showSettingsSheet(context),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 260),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.025),
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                ),
              );
            },
            child: _buildCurrentScreen(),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: isDark
                  ? const Color(0xFF24344B)
                  : AppTheme.lightGreyBorder,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: _setTab,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book_rounded),
              label: 'Guides',
            ),
            NavigationDestination(
              icon: Icon(Icons.backpack_outlined),
              selectedIcon: Icon(Icons.backpack_rounded),
              label: 'Kit',
            ),
            NavigationDestination(
              icon: Icon(Icons.medical_services_outlined),
              selectedIcon: Icon(Icons.medical_services_rounded),
              label: 'Actions',
            ),
            NavigationDestination(
              icon: Icon(Icons.call_outlined),
              selectedIcon: Icon(Icons.call_rounded),
              label: 'Contacts',
            ),
          ],
        ),
      ),
    );
  }
}
