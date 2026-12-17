import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Artwork cropped from the mockup screenshots, stored in assets/images/.
class AppArt extends StatelessWidget {
  final String name;
  final double? width;
  final double? height;
  final BoxFit fit;

  const AppArt(
    this.name, {
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/$name.png',
      width: width,
      height: height,
      fit: fit,
    );
  }
}

/// The Eagle Motors logo, cropped from the artwork you supplied.
class SafeCarLogo extends StatelessWidget {
  final double height;

  const SafeCarLogo({super.key, this.height = 170});

  @override
  Widget build(BuildContext context) {
    return AppArt('eagle_motors', height: height);
  }
}

/// Small text wordmark used in the home app bar.
class BrandWordmark extends StatelessWidget {
  final double fontSize;

  const BrandWordmark({super.key, this.fontSize = 26});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
        children: const [
          TextSpan(text: 'EAGLE ', style: TextStyle(color: AppColors.navy)),
          TextSpan(text: 'MOTORS', style: TextStyle(color: AppColors.primary)),
        ],
      ),
    );
  }
}

/// Top bar used on every flow screen: round back button, centred title,
/// and an optional action (e.g. "Skip") on the right.
class ScreenHeader extends StatelessWidget {
  final String? title;
  final bool showBack;
  final Widget? trailing;

  const ScreenHeader({
    super.key,
    this.title,
    this.showBack = true,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: SizedBox(
        height: 48,
        child: Row(
          children: [
            SizedBox(
              width: 64,
              child: Align(
                alignment: Alignment.centerLeft,
                child: showBack
                    ? _CircleIconButton(
                        icon: Icons.chevron_left,
                        onTap: () => Navigator.maybePop(context),
                      )
                    : const SizedBox.shrink(),
              ),
            ),
            Expanded(
              child: Text(
                title ?? '',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.navy,
                ),
              ),
            ),
            ConstrainedBox(constraints: const BoxConstraints(minWidth: 64), child: Align(alignment: Alignment.centerRight, widthFactor: 1,
                child: trailing ?? const SizedBox.shrink(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 8),
          ],
        ),
        child: Icon(icon, color: AppColors.navy),
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool outlined;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final content = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(label, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
        if (icon != null) ...[
          const SizedBox(width: 10),
          Icon(icon, size: 22),
        ],
      ],
    );
    final shape = RoundedRectangleBorder(borderRadius: BorderRadius.circular(30));

    return SizedBox(
      height: 58,
      width: double.infinity,
      child: outlined
          ? OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.navy,
                side: const BorderSide(color: AppColors.border),
                shape: shape,
              ),
              child: content,
            )
          : ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                disabledBackgroundColor: AppColors.border,
                elevation: 0,
                shape: shape,
              ),
              child: content,
            ),
    );
  }
}

OutlineInputBorder _pill([Color color = AppColors.border]) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(30),
      borderSide: BorderSide(color: color),
    );

class AppTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final IconData icon;
  final bool obscure;
  final Widget? suffix;
  final TextInputType keyboardType;

  const AppTextField({
    super.key,
    this.controller,
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.suffix,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.muted),
        prefixIcon: Icon(icon, color: AppColors.muted),
        suffixIcon: suffix,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
        border: _pill(),
        enabledBorder: _pill(),
        focusedBorder: _pill(AppColors.primary),
      ),
    );
  }
}

/// Bottom bar: Home, Trips, centre car button (live tracking), Alerts, Profile.
/// Pass -1 for currentIndex when no tab should be highlighted.
class AppBottomNav extends StatelessWidget {
  final int currentIndex;

  const AppBottomNav({super.key, required this.currentIndex});

  Widget _navItem(
    BuildContext context,
    int index,
    IconData icon,
    String label,
    String route,
  ) {
    final active = index == currentIndex;
    final color = active ? AppColors.primary : AppColors.muted;

    return Expanded(
      child: InkWell(
        onTap: active ? null : () => Navigator.pushReplacementNamed(context, route),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: active ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 70,
          child: Row(
            children: [
              _navItem(context, 0, Icons.home_rounded, 'Home', '/home'),
              _navItem(context, 1, Icons.bar_chart_rounded, 'Trips', '/trips'),
              Expanded(
                child: Center(
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => Navigator.pushReplacementNamed(context, '/tracking'),
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.directions_car, color: Colors.white),
                    ),
                  ),
                ),
              ),
              _navItem(context, 3, Icons.notifications_none_rounded, 'Alerts', '/alerts'),
              _navItem(context, 4, Icons.person_outline_rounded, 'Profile', '/profile'),
            ],
          ),
        ),
      ),
    );
  }
}

class PlaceholderScreen extends StatelessWidget {
  final String title;

  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(title: title, showBack: false),
            const Expanded(
              child: Center(
                child: Text('Coming soon', style: TextStyle(color: AppColors.muted)),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: -1),
    );
  }
}
