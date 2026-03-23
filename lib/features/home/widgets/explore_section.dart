import 'package:flutter/material.dart';

class ExploreSection extends StatelessWidget {
  final String title;
  final List<String> images; // URLs or assets
  final bool isNetwork;

  const ExploreSection({
    super.key,
    required this.title,
    required this.images,
    this.isNetwork = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔥 Title
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          // 🧩 Grid (2 columns)
          GridView.builder(
            itemCount: images.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, // 👈 like Amazon (3 per row)
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1,
            ),
            itemBuilder: (context, index) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: _buildImage(images[index]),
              );
            },
          ),

          const SizedBox(height: 10),

          // 🔗 Footer
          const Text(
            "See all offers",
            style: TextStyle(color: Colors.blue, fontSize: 13),
          ),
        ],
      ),
    );
  }

  // 🔥 Image builder with loading
  Widget _buildImage(String path) {
    if (!isNetwork) {
      return Image.asset(path, fit: BoxFit.cover);
    }

    return Image.network(
      path,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;

        return Container(
          color: Colors.grey[200],
          child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey[200],
          child: const Icon(Icons.image_not_supported),
        );
      },
    );
  }
}
