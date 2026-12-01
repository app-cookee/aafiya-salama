import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/views/home/widgets/custom_bottom_nav_bar.dart';
import 'package:aafiya_salama/src/presentation/views/home/widgets/home_dashboard_body.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ValueNotifier<int> _currentIndex = ValueNotifier<int>(0);

  @override
  void dispose() {
    _currentIndex.dispose();
    super.dispose();
  }

  void _onItemTapped(int index) {
    if (_currentIndex.value == index) return;
    _currentIndex.value = index;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    final navItems = [
      BottomNavItem(
        label: l10n.navHome,
        icon: Icons.home_outlined,
        activeIcon: Icons.home,
      ),
      BottomNavItem(
        label: l10n.navPolicies,
        icon: Icons.verified_user_outlined,
        activeIcon: Icons.verified_user,
      ),
      BottomNavItem(
        label: l10n.navClaims,
        icon: Icons.description_outlined,
        activeIcon: Icons.description,
      ),
      BottomNavItem(
        label: l10n.navProfile,
        icon: Icons.person_outline,
        activeIcon: Icons.person,
      ),
    ];

    return Scaffold(
      backgroundColor: colors.canvasBg,
      extendBody: true,
      body: ValueListenableBuilder<int>(
        valueListenable: _currentIndex,
        builder: (context, index, _) {
          return HomeDashboardBody(
            activeTabLabel: navItems[index].label,
            onSignOut: () => context.router.replaceAll([const SignInRoute()]),
          );
        },
      ),
      bottomNavigationBar: CustomBottomNavBar(
        items: navItems,
        selectedIndex: _currentIndex,
        onItemSelected: _onItemTapped,
      ),
    );
  }
}
