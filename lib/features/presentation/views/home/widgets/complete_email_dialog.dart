import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/auth_controller.dart';
import '../../../controllers/theme_controller.dart';
import '../../../widgets/primary_button.dart';
import '../../../../../utils/constants/fonts.dart';
import '../../../../../utils/constants/sizes.dart';

/// Mandatory center-screen dialog shown on the home screen for users whose
/// email is still a phone-OTP placeholder (`@temp.phone.com`). It collects a
/// real email (and name, if missing) and cannot be dismissed until submitted.
Future<void> showCompleteEmailDialog(
  BuildContext context, {
  required bool needsName,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _CompleteEmailDialog(needsName: needsName),
  );
}

class _CompleteEmailDialog extends StatelessWidget {
  final bool needsName;

  const _CompleteEmailDialog({required this.needsName});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();
    final XThemeController themeController = Get.find<XThemeController>();

    return PopScope(
      canPop: false,
      child: Dialog(
        backgroundColor: themeController.backgroundColor,
        insetPadding: EdgeInsets.symmetric(horizontal: XSizes.paddingLg),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(XSizes.paddingLg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Complete Your Profile',
                  style: TextStyle(
                    fontSize: XSizes.textSizeXl,
                    fontWeight: FontWeight.bold,
                    fontFamily: XFonts.lexend,
                    color: themeController.textColor,
                  ),
                ),
                SizedBox(height: XSizes.spacingSm),
                Text(
                  needsName
                      ? 'Please add your name and email to continue.'
                      : 'Please add your email to continue.',
                  style: TextStyle(
                    fontSize: XSizes.textSizeSm,
                    color: Colors.grey,
                    fontFamily: XFonts.lexend,
                  ),
                ),
                SizedBox(height: XSizes.spacingXl),

                if (needsName) ...[
                  _fieldLabel('Full Name', themeController),
                  SizedBox(height: XSizes.spacingSm),
                  _textField(
                    controller: authController.profileNameController,
                    hint: 'Enter your full name',
                    keyboardType: TextInputType.name,
                    themeController: themeController,
                    textCapitalization: TextCapitalization.words,
                  ),
                  SizedBox(height: XSizes.spacingLg),
                ],

                _fieldLabel('Email', themeController),
                SizedBox(height: XSizes.spacingSm),
                _textField(
                  controller: authController.profileEmailController,
                  hint: 'example@gmail.com',
                  keyboardType: TextInputType.emailAddress,
                  themeController: themeController,
                ),

                SizedBox(height: XSizes.spacingXl),
                Obx(
                  () => SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: PrimaryButton(
                      text: 'Continue',
                      isLoading: authController.isLoading.value,
                      onPressed: () {
                        FocusScope.of(context).unfocus();
                        authController.updateProfile(fromSheet: true);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _fieldLabel(String label, XThemeController themeController) {
    return Text(
      label,
      style: TextStyle(
        fontSize: XSizes.textSizeSm,
        fontWeight: FontWeight.w500,
        color: themeController.textColor,
        fontFamily: XFonts.lexend,
      ),
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String hint,
    required TextInputType keyboardType,
    required XThemeController themeController,
    TextCapitalization textCapitalization = TextCapitalization.none,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
      cursorColor: themeController.primaryColor,
      style: TextStyle(
        color: themeController.textColor,
        fontFamily: XFonts.lexend,
        fontSize: XSizes.textSizeSm,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: themeController.textColor.withValues(alpha: 0.5),
          fontSize: XSizes.textSizeSm,
          fontFamily: XFonts.lexend,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: themeController.primaryColor, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: themeController.primaryColor, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: themeController.primaryColor.withValues(alpha: 0.5),
            width: 1,
          ),
        ),
      ),
    );
  }
}
