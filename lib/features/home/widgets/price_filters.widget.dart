import 'package:ecommerce/features/home/widgets/filter_chip.widget.dart';
import 'package:flutter/material.dart';

class PriceFilters extends StatelessWidget {
  const PriceFilters({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        children: const [
          FilterChipWidget(label: "Categories"),
          FilterChipWidget(label: "Under ₹299"),
          FilterChipWidget(label: "₹300 - ₹599"),
          FilterChipWidget(label: "₹600+"),
        ],
      ),
    );
  }
}
