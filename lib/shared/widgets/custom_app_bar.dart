import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_assets.dart';
import 'custom_search_bar.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onLogoPressed;
  final VoidCallback? onNotificationPressed;
  final bool showNotification;

  const CustomAppBar({
    super.key,
    required this.onLogoPressed,
    this.onNotificationPressed,
    this.showNotification = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(110);

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Container(
        color: AppColors.appBarBackground,
        child: SafeArea(
          bottom: false,
          child: Container(
            height: 110,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.appBarBackground,
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Top Row: Logo + Notification
                SizedBox(
                  height: 44,
                  child: Row(
                    children: [
                      // ✅ Logo Only - Opens Drawer
                      _buildLogo(),

                      const Spacer(),

                      // Notification Button
                      if (showNotification) _buildNotificationButton(),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                // Search Bar
                const SizedBox(
                  height: 42,
                  child: CustomSearchBar(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ✅ Logo Only - Tap to open drawer
  Widget _buildLogo() {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onLogoPressed,
        borderRadius: BorderRadius.circular(8),
        splashColor: AppColors.primary.withOpacity(0.1),
        highlightColor: AppColors.primary.withOpacity(0.05),
        child: SizedBox(
          height: 40,
          child: CachedNetworkImage(
            imageUrl: AppAssets.logoUrl,
            fit: BoxFit.contain,
            placeholder: (context, url) => const SizedBox(
              width: 100,
              child: Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
            errorWidget: (context, url, error) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                'Taiba Mart',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Notification Button
  Widget _buildNotificationButton() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onNotificationPressed,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.border,
                  width: 1,
                ),
              ),
              child: const Icon(
                Icons.notifications_outlined,
                color: AppColors.textSecondary,
                size: 22,
              ),
            ),
          ),
        ),
        // Badge
        Positioned(
          right: 8,
          top: 8,
          child: Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(
              color: AppColors.cartBadge,
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}