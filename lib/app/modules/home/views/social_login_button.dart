// lib/app/modules/auth/widgets/social_login_button.dart
import 'package:flutter/material.dart';
import '../appcolor/app_colors.dart';

enum SocialIconType { google, apple, facebook }

class SocialLoginButton extends StatelessWidget {
  final String icon;
  final SocialIconType iconType;
  final VoidCallback? onPressed;

  const SocialLoginButton({
    Key? key,
    required this.icon,
    required this.iconType,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed ?? _handleSocialLogin,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
          border: Border.all(color: AppColors.divider, width: 1),
        ),
        child: Center(
          child: Image.asset(
            icon,
            width: 30,
            height: 30,
          ),
        ),
      ),
    );
  }

  void _handleSocialLogin() {
    switch (iconType) {
      case SocialIconType.google:
        print('Google login tapped');
        // Implement Google login logic
        break;
      case SocialIconType.apple:
        print('Apple login tapped');
        // Implement Apple login logic
        break;
      case SocialIconType.facebook:
        print('Facebook login tapped');
        // Implement Facebook login logic
        break;
    }
  }
}