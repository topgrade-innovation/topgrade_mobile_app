import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/bottom_nav_controller.dart';
import '../../controllers/theme_controller.dart';
import '../../../../utils/constants/icons.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/fonts.dart';
import '../../../../utils/helpers/token_helper.dart';
import 'pages/home_page.dart';
import 'pages/my_learning_page.dart';
import 'pages/notifications_page.dart';
import 'pages/profile_page.dart';
import 'widgets/complete_email_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _sheetShown = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkTempEmail();
    });
  }

  // Phone-OTP users start with a placeholder email; force them to set a real
  // one via a mandatory bottom sheet before they use the app. We ask the
  // server (source of truth, temp-email aware) rather than local storage,
  // which may be empty for users upgrading from an older app version.
  Future<void> _checkTempEmail() async {
    if (_sheetShown || !mounted) return;

    final authController = Get.find<AuthController>();
    final status = await authController.fetchProfileStatus();
    if (status == null || status.isProfileComplete) return;

    if (!mounted) return;
    _sheetShown = true;

    // The status endpoint only returns the user object once the profile is
    // complete, so fall back to the locally stored name for prefill. Show the
    // name field if the server reports no name OR we have no name to submit,
    // otherwise submitting a hidden empty name would fail validation.
    final localName = (await TokenHelper.getUserFullname() ?? '').trim();
    final needsName = !status.hasName || localName.isEmpty;

    authController.profileNameController.text = localName;
    authController.profileEmailController.clear();

    if (!mounted) return;
    await showCompleteEmailDialog(context, needsName: needsName);
  }

  @override
  Widget build(BuildContext context) {
    final BottomNavController bottomNavController = Get.put(
      BottomNavController(),
    );

    return GetBuilder<XThemeController>(
      builder: (themeController) {
        return Obx(
          () => Scaffold(
            backgroundColor: themeController.backgroundColor,
            body: _getSelectedPage(
              bottomNavController.selectedIndex,
              themeController,
              bottomNavController,
            ),
            bottomNavigationBar: Container(
              decoration: BoxDecoration(
                color: themeController.backgroundColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: XSizes.paddingMd,
                    vertical: XSizes.paddingSm,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildNavItem(
                        0,
                        XIcons.icHome,
                        XIcons.icHomeActive,
                        'Home',
                        bottomNavController,
                        themeController,
                      ),
                      _buildNavItem(
                        1,
                        XIcons.icBook,
                        XIcons.icBookActive,
                        'My Learning',
                        bottomNavController,
                        themeController,
                      ),
                      _buildNavItem(
                        2,
                        XIcons.icEnvelop,
                        XIcons.icEnvelopActive,
                        'Notifications',
                        bottomNavController,
                        themeController,
                      ),
                      _buildNavItem(
                        3,
                        XIcons.icProfile,
                        XIcons.icProfileActive,
                        'Profile',
                        bottomNavController,
                        themeController,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavItem(
    int index,
    String inactiveIcon,
    String activeIcon,
    String label,
    BottomNavController controller,
    XThemeController themeController,
  ) {
    final bool isSelected = controller.selectedIndex == index;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: XSizes.paddingMd,
        vertical: XSizes.paddingXs,
      ),
      child: GestureDetector(
        onTap: () => controller.changeTab(index),
        behavior: HitTestBehavior.opaque,
        child: Container(
          padding: EdgeInsets.all(XSizes.paddingXs),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                isSelected ? activeIcon : inactiveIcon,
                width: XSizes.iconSizeMd,
                height: XSizes.iconSizeMd,
                colorFilter: ColorFilter.mode(
                  isSelected ? themeController.primaryColor : Colors.grey,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(height: XSizes.spacingXs),
              Text(
                label,
                style: TextStyle(
                  fontSize: XSizes.textSizeXxs,
                  fontFamily: XFonts.lexend,
                  color: isSelected ? themeController.primaryColor : Colors.grey,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _getSelectedPage(
    int index,
    XThemeController themeController,
    BottomNavController bottomNavController,
  ) {
    Widget page;
    switch (index) {
      case 0:
        page = const HomePage();
        break;
      case 1:
        page = const MyLearningPage();
        break;
      case 2:
        page = const NotificationsPage();
        break;
      case 3:
        page = ProfilePage();
        break;
      default:
        page = const HomePage();
    }

    return AnimatedBuilder(
      animation: bottomNavController.fadeAnimation,
      builder: (context, child) {
        return FadeTransition(
          opacity: bottomNavController.fadeAnimation,
          child: SlideTransition(
            position: bottomNavController.slideAnimation,
            child: page,
          ),
        );
      },
    );
  }
}
