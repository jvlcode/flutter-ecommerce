import 'package:ecommerce/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class AmazonHeader extends StatelessWidget {
  const AmazonHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: AppColors.primary,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            children: [
              const Icon(Icons.menu, color: AppColors.white),

              const SizedBox(width: 10),

              // Amazon Logo Text
              RichText(
                text: const TextSpan(
                  children: [
                    TextSpan(
                      text: 'amazeshop',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: '.in',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // Sign in
              const Text('Sign in', style: TextStyle(color: AppColors.white)),

              const SizedBox(width: 10),

              const Icon(Icons.person_outline, color: AppColors.white),

              const SizedBox(width: 10),

              // Cart with badge
              Stack(
                children: [
                  const Icon(
                    Icons.shopping_cart_outlined,
                    color: AppColors.white,
                    size: 28,
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: const Text(
                        '0',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // 🔍 Search Bar
        Container(
          color: const Color(0xFF131921),
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  height: 45,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  alignment: Alignment.centerLeft,
                  child: const Text(
                    "Search Amazon.in",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),

              const SizedBox(width: 5),

              Container(
                height: 45,
                width: 50,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.search, color: Colors.black),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
