import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/product.dart';
import '../providers/cart_provider.dart';
import '../providers/favorite_provider.dart';
import '../providers/product_provider.dart';

class ProductDetailsPage extends StatelessWidget {
  final Product product;

  const ProductDetailsPage({
    super.key,
    required this.product,
  });

  void showOfflineMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("لا يمكنك تنفيذ هذا الإجراء بدون إنترنت"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favoriteProvider = context.watch<FavoriteProvider>();
    final productProvider = context.watch<ProductProvider>();
    final isFavorite = favoriteProvider.isFavorite(product);
    final isOffline = productProvider.isOffline;

    return Scaffold(
      backgroundColor: const Color(0xffFBF7F0),
      appBar: AppBar(
        title: const Text(
          "تفاصيل المنتج",
          style: TextStyle(
            color: Color(0xff1E1A17),
            fontWeight: FontWeight.w900,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xffFBF7F0),
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xff1E1A17)),
        actions: [
          IconButton(
            onPressed: () {
              if (isOffline) {
                showOfflineMessage(context);
                return;
              }

              favoriteProvider.toggleFavorite(product);
            },
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.red : Colors.grey,
            ),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isOffline)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xffF3E8D8),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text(
                      "أنت بدون إنترنت، لا يمكنك الإضافة للسلة أو المفضلة",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xff1E1A17),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                Container(
                  height: 240,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.09),
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: Image.network(
                      product.image,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return const Center(
                          child: Icon(Icons.image_not_supported, size: 55),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Color(0xff1E1A17),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  product.category,
                  style: const TextStyle(
                    color: Colors.black45,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "\$${product.price.toStringAsFixed(0)}",
                  style: const TextStyle(
                    color: Color(0xffC89B3C),
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  "الوصف",
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                    color: Color(0xff1E1A17),
                  ),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: Text(
                    product.description,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                      height: 1.6,
                    ),
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          isOffline ? Colors.grey : const Color(0xff1E1A17),
                      foregroundColor: const Color(0xffD4AF37),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                    ),
                    onPressed: () {
                      if (isOffline) {
                        showOfflineMessage(context);
                        return;
                      }

                      context.read<CartProvider>().addToCart(product);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("تمت إضافة المنتج إلى السلة"),
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_bag_outlined),
                    label: const Text(
                      "إضافة إلى السلة",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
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
}