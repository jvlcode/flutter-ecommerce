import 'package:ecommerce/features/home/widgets/deal_section.dart';
import 'package:ecommerce/models/product_model.dart';
import 'package:ecommerce/features/common/widgets/app_bar_widget.dart';
import 'package:ecommerce/features/home/widgets/categories_delegate.widget.dart';
import 'package:ecommerce/features/home/widgets/category_section.widget.dart';
import 'package:ecommerce/features/home/widgets/explore_section.dart';
import 'package:ecommerce/features/common/widgets/footer.widget.dart';
import 'package:ecommerce/features/home/widgets/price_filters.widget.dart';
import 'package:ecommerce/features/home/widgets/products_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ✅ Categories moved here (top-level)
  final categories = [
    {
      "title": "Bazaar",
      "image": "https://images.unsplash.com/photo-1542831371-d531d36971e6",
    },
    {
      "title": "Pay",
      "image": "https://images.unsplash.com/photo-1563013544-824ae1b704d3",
    },
    {
      "title": "Mobiles",
      "image": "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9",
    },
    {
      "title": "Fashion",
      "image":
          "https://plus.unsplash.com/premium_photo-1718913936342-eaafff98834b?q=80&w=1172&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
    },
    {
      "title": "Electronics",
      "image": "https://images.unsplash.com/photo-1518770660439-4636190af475",
    },
  ];

  var products = [
    Product(
      title: "Socks Combo Pack",
      image:
          "https://cdn.pixabay.com/photo/2012/10/05/01/34/sock-59641_1280.jpg",
      price: 117,
      oldPrice: 499,
      discount: 77,
      bought: "8K+ bought in past month",
    ),
    Product(
      title: "Camera Gimbal",
      image:
          "https://cdn.pixabay.com/photo/2014/08/29/14/53/camera-431119_1280.jpg",
      price: 179,
      oldPrice: 399,
      discount: 55,
      bought: "200+ bought",
    ),
    Product(
      title: "Wireless Earbuds",
      image:
          "https://cdn.pixabay.com/photo/2020/05/14/09/54/earphones-5193970_1280.jpg",
      price: 899,
      oldPrice: 1999,
      discount: 55,
      bought: "15K+ bought in past month",
    ),
    Product(
      title: "Smart Fitness Band",
      image:
          "https://cdn.pixabay.com/photo/2016/12/13/12/37/heart-rate-monitoring-device-1903997_1280.jpg",
      price: 1299,
      oldPrice: 2999,
      discount: 57,
      bought: "5K+ bought recently",
    ),
    Product(
      title: "Bluetooth Speaker",
      image:
          "https://cdn.pixabay.com/photo/2020/08/09/17/07/speaker-5476085_1280.jpg",
      price: 499,
      oldPrice: 1499,
      discount: 66,
      bought: "12K+ bought in past month",
    ),
    Product(
      title: "Laptop Backpack",
      image:
          "https://cdn.pixabay.com/photo/2020/09/03/12/25/school-supplies-5541102_1280.jpg",
      price: 699,
      oldPrice: 1999,
      discount: 65,
      bought: "3K+ bought recently",
    ),

    Product(
      title: "Running Shoes",
      image:
          "https://cdn.pixabay.com/photo/2014/06/18/18/42/running-shoe-371625_1280.jpg",
      price: 1499,
      oldPrice: 3499,
      discount: 57,
      bought: "10K+ bought in past month",
    ),

    Product(
      title: "Gaming Mouse",
      image:
          "https://cdn.pixabay.com/photo/2017/11/09/16/44/computer-2934025_1280.jpg",
      price: 799,
      oldPrice: 1599,
      discount: 50,
      bought: "7K+ bought recently",
    ),
    Product(
      title: "Mechanical Keyboard",
      image:
          "https://cdn.pixabay.com/photo/2022/08/14/16/39/keyboard-7386244_1280.jpg",
      price: 2499,
      oldPrice: 4999,
      discount: 50,
      bought: "1K+ bought",
    ),
    Product(
      title: "Portable Power Bank",
      image:
          "https://cdn.pixabay.com/photo/2015/03/27/14/44/promotional-products-694792_1280.jpg",
      price: 999,
      oldPrice: 1999,
      discount: 50,
      bought: "9K+ bought in past month",
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // 🔥 AMAZON HEADER
            SliverAppBar(
              pinned: true,
              expandedHeight: 120,
              backgroundColor: const Color(0xFF131921),
              elevation: 0,

              // ✅ SHOW SEARCH ONLY WHEN SCROLLED
              title: Builder(
                builder: (context) {
                  final settings = context
                      .dependOnInheritedWidgetOfExactType<
                        FlexibleSpaceBarSettings
                      >();

                  if (settings == null) {
                    return _buildCollapsedSearchBar();
                  }

                  final isCollapsed =
                      settings.currentExtent <= settings.minExtent + 10;

                  return isCollapsed
                      ? _buildCollapsedSearchBar()
                      : const SizedBox();
                },
              ),
              flexibleSpace: const FlexibleSpaceBar(background: AmazonHeader()),
            ),

            // 🔥 MAIN CONTENT
            SliverToBoxAdapter(
              child: CategoriesSection(categories: categories),
            ),
            // 🔥 STICKY CATEGORIES
            SliverPersistentHeader(
              pinned: true,
              delegate: CategoriesHeaderDelegate(
                SizedBox(height: 30, child: PriceFilters()),
              ),
            ),
            SliverToBoxAdapter(child: DealSection()),
            SliverToBoxAdapter(child: ProductSection(products: products)),
            SliverToBoxAdapter(
              child: ExploreSection(
                title: "Explore mobile accessories | Up to 70% off",
                images: [
                  "https://images.unsplash.com/photo-1510557880182-3d4d3cba35a5", // headphones + phone
                  "https://images.pexels.com/photos/404280/pexels-photo-404280.jpeg?auto=compress&cs=tinysrgb&w=600", // chargers + cables
                  "https://images.unsplash.com/photo-1567581935884-3349723552ca?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D", // smartwatch + earbuds
                  "https://images.unsplash.com/photo-1592899677977-9c10ca588bbd?q=80&w=629&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D", // cases + accessories
                ],
              ),
            ),
            SliverToBoxAdapter(child: AmazonFooter()),
          ],
        ),
      ),
    );
  }
}

// ------------------------------
// 🔍 COLLAPSED SEARCH BAR
// ------------------------------
Widget _buildCollapsedSearchBar() {
  return Container(
    height: 40,
    padding: const EdgeInsets.symmetric(horizontal: 8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(8),
    ),
    child: const Row(
      children: [
        Icon(Icons.search, color: Colors.black54),
        SizedBox(width: 8),
        Text(
          "Search Amazon.in",
          style: TextStyle(color: Colors.black54, fontSize: 14),
        ),
      ],
    ),
  );
}
