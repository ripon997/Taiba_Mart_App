import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

class CustomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final int cartItemCount;

  const CustomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.cartItemCount = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.navBarBackground,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 56, // ✅ Fixed exact height
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center, // ✅ Center items
              children: [
                _buildNavItem(
                  context: context,
                  index: 0,
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home_rounded,
                  label: AppStrings.home,
                ),
                _buildNavItem(
                  context: context,
                  index: 1,
                  icon: Icons.grid_view_outlined,
                  activeIcon: Icons.grid_view_rounded,
                  label: AppStrings.categories,
                ),
                _buildNavItem(
                  context: context,
                  index: 2,
                  icon: Icons.shopping_cart_outlined,
                  activeIcon: Icons.shopping_cart_rounded,
                  label: AppStrings.cart,
                  showBadge: cartItemCount > 0,
                  badgeCount: cartItemCount,
                ),
                _buildNavItem(
                  context: context,
                  index: 3,
                  icon: Icons.person_outline_rounded,
                  activeIcon: Icons.person_rounded,
                  label: AppStrings.account,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required int index,
    required IconData icon,
    required IconData activeIcon,
    required String label,
    bool showBadge = false,
    int badgeCount = 0,
  }) {
    final bool isSelected = currentIndex == index;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onTap(index),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            height: 52, // ✅ Fixed height for nav item
            margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
            decoration: isSelected
                ? BoxDecoration(
              color: AppColors.primaryExtraLight,
              borderRadius: BorderRadius.circular(10),
            )
                : null,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // ✅ Center content
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon with Badge
                SizedBox(
                  height: 26, // ✅ Fixed icon container height
                  child: _buildIconWithBadge(
                    icon: isSelected ? activeIcon : icon,
                    isSelected: isSelected,
                    showBadge: showBadge,
                    badgeCount: badgeCount,
                  ),
                ),
                const SizedBox(height: 2),
                // Label
                SizedBox(
                  height: 14, // ✅ Fixed label height
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      label,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected
                            ? AppColors.navBarSelected
                            : AppColors.navBarUnselected,
                      ),
                      maxLines: 1,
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

  Widget _buildIconWithBadge({
    required IconData icon,
    required bool isSelected,
    required bool showBadge,
    required int badgeCount,
  }) {
    Widget iconWidget = Icon(
      icon,
      size: 22,
      color: isSelected
          ? AppColors.navBarSelected
          : AppColors.navBarUnselected,
    );

    if (showBadge && badgeCount > 0) {
      return Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          iconWidget,
          Positioned(
            right: -10,
            top: -4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.cartBadge,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.white,
                  width: 1,
                ),
              ),
              constraints: const BoxConstraints(
                minWidth: 16,
                minHeight: 14,
              ),
              child: Text(
                badgeCount > 99 ? '99+' : badgeCount.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 8,
                  fontWeight: FontWeight.bold,
                  height: 1,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      );
    }

    return iconWidget;
  }
}