import 'package:ecommerce/features/home/widgets/category_item.dart';
import 'package:flutter/material.dart';

class CategoriesSection extends StatelessWidget {
  final List<Map<String, String>> categories;

  const CategoriesSection({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white, // important for sticky look
      height: 120,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final item = categories[index];
          return CategoryItem(title: item["title"]!, image: item["image"]!);
        },
      ),
    );
  }
}
