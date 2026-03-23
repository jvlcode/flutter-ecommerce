import 'package:flutter/material.dart';

class CategoriesHeaderDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;

  CategoriesHeaderDelegate(this.child);

  @override
  double get minExtent => 30;

  @override
  double get maxExtent => 30;

  @override
  Widget build(context, shrinkOffset, overlapsContent) {
    return child;
  }

  @override
  bool shouldRebuild(_) => false;
}
