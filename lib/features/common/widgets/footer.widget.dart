import 'package:ecommerce/features/common/widgets/footer_item.widget.dart';
import 'package:flutter/material.dart';

class AmazonFooter extends StatelessWidget {
  const AmazonFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 🔼 Top of Page
        Container(
          width: double.infinity,
          color: const Color(0xFF3E4A59),
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: const [
              Icon(Icons.keyboard_arrow_up, color: Colors.white),
              SizedBox(height: 4),
              Text("TOP OF PAGE", style: TextStyle(color: Colors.white)),
            ],
          ),
        ),

        // 📋 Links Section
        Container(
          color: const Color(0xFF232F3E),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    FooterItem("Your Amazon.in"),
                    FooterItem("Amazon Pay"),
                    FooterItem("Amazon Live"),
                    FooterItem("Your Account"),
                    FooterItem("Your Returns"),
                    FooterItem("Sell"),
                  ],
                ),
              ),

              // Right column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    FooterItem("Your Orders"),
                    FooterItem("Amazon App Download"),
                    FooterItem("Your Lists"),
                    FooterItem("Your Recently Viewed Items"),
                    FooterItem("Recalls and Product Safety Alerts"),
                    FooterItem("Customer Service"),
                  ],
                ),
              ),
            ],
          ),
        ),

        // 🌐 Language + Sign in
        Container(
          color: const Color(0xFF131A22),
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: const [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.language, color: Colors.white),
                  SizedBox(width: 6),
                  Text("English", style: TextStyle(color: Colors.white)),
                ],
              ),
              SizedBox(height: 20),
              Text(
                "Already a customer? Sign in",
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),

        // 📄 Bottom Links
        Container(
          color: const Color(0xFF131A22),
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: const [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FooterItem("Conditions of Use"),
                  SizedBox(width: 10),
                  FooterItem("Privacy Notice"),
                  SizedBox(width: 10),
                  FooterItem("Interest-Based Ads"),
                ],
              ),
              SizedBox(height: 10),
              Text(
                "© 1996-2026, Amazon.com, Inc. and its affiliates",
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
