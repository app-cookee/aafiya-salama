import 'package:aafiya_salama/app/constants/storage_constants.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/router/app_router.gr.dart';
import 'package:aafiya_salama/app/services/local_storage_service.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/views/claims/claims_screen.dart';
import 'package:aafiya_salama/src/presentation/views/home/home_screen.dart';
import 'package:aafiya_salama/src/presentation/views/navigation/widgets/custom_bottom_nav_bar.dart';
import 'package:aafiya_salama/src/presentation/views/navigation/widgets/exit_confirmation_dialog.dart';
import 'package:aafiya_salama/src/presentation/views/profile/profile_screen.dart';
import 'package:aafiya_salama/src/presentation/views/providers/providers_screen.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Root authenticated navigation shell
/// navigation architecture: `PopScope` back-to-Home + exit prompt, `Stack`
/// with preserved Home/Profile state, and [CustomBottomNavBar].
@RoutePage()
class BottomNavigationScreen extends StatefulWidget {
  const BottomNavigationScreen({super.key, this.selectedIndex = 0});

  final int selectedIndex;

  @override
  State<BottomNavigationScreen> createState() => BottomNavigationScreenState();
}

class BottomNavigationScreenState extends State<BottomNavigationScreen> {
  late final ValueNotifier<int> _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = ValueNotifier<int>(widget.selectedIndex);
  }

  @override
  void didUpdateWidget(covariant BottomNavigationScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      _selectedIndex.value = widget.selectedIndex;
    }
  }

  @override
  void dispose() {
    _selectedIndex.dispose();
    super.dispose();
  }

  void switchToTab(int index) {
    if (_selectedIndex.value == index) return;
    _selectedIndex.value = index;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    final navItems = [
      BottomNavItem(label: l10n.navHome, iconAsset: AppImages.icNavHome),
      BottomNavItem(label: l10n.navClaims, iconAsset: AppImages.icNavClaims),
      BottomNavItem(
        label: l10n.navProviders,
        iconAsset: AppImages.icNavProviders,
      ),
      BottomNavItem(label: l10n.navProfile, iconAsset: AppImages.icNavProfile),
    ];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        if (_selectedIndex.value != 0) {
          _selectedIndex.value = 0;
          return;
        }

        final shouldExit = await ExitConfirmationDialog.show(context);
        if (shouldExit == true && mounted) {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        backgroundColor: colors.canvasBg,
        extendBody: true,
        body: ValueListenableBuilder<int>(
          valueListenable: _selectedIndex,
          builder: (context, index, _) {
            return Stack(
              children: [
                Offstage(
                  offstage: index != 0,
                  child: HomeScreen(
                    onViewAllClaims: () => switchToTab(1),
                    onFindCare: () => switchToTab(2),
                    onProfileTap: () => switchToTab(3),
                  ),
                ),
                Offstage(
                  offstage: index != 3,
                  child: ProfileScreen(
                    onSignOut: () async {
                      await LocalStorage.setBool(StorageKey.isLoggedIn, false);
                      await LocalStorage.remove(StorageKey.appPin);
                      await LocalStorage.remove(StorageKey.useBiometrics);
                      if (context.mounted) {
                        context.router.replaceAll([const SignInRoute()]);
                      }
                    },
                  ),
                ),
                if (index == 1) const ClaimsScreen(),
                if (index == 2) const ProvidersScreen(),
              ],
            );
          },
        ),
        bottomNavigationBar: CustomBottomNavBar(
          items: navItems,
          selectedIndex: _selectedIndex,
          onItemSelected: switchToTab,
        ),
      ),
    );
  }
}
