import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon(
          //   Icons.home_rounded,
          //   size: 80,
          //   color: AppColors.primary,
          // ),
          SizedBox(height: 16),
          Text(
            'Home Page',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 8),
          // Text(
          //   'Welcome to Taiba Mart',
          //   style: TextStyle(
          //     fontSize: 16,
          //     color: AppColors.textSecondary,
          //   ),
          // ),
        ],
      ),
    );
  }
}