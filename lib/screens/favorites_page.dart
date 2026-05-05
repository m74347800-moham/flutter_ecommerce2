import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favorite_provider.dart';
import '../widgets/product_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoriteProvider>().favorites;

    return Scaffold(
      backgroundColor: const Color(0xffFBF7F0),
      appBar: AppBar(
        title: const Text(
          "المفضلة",
          style: TextStyle(
            color: Color(0xff1E1A17),
            fontWeight: FontWeight.w900,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xffFBF7F0),
        elevation: 0,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: favorites.isEmpty
              ? const Center(
                  child: Text(
                    "لا توجد منتجات في المفضلة",
                    style: TextStyle(fontSize: 18, color: Colors.black45),
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.fromLTRB(22, 18, 22, 110),
                  itemCount: favorites.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.62,
                    crossAxisSpacing: 18,
                    mainAxisSpacing: 22,
                  ),
                  itemBuilder: (context, index) {
                    return ProductCard(product: favorites[index]);
                  },
                ),
        ),
      ),
    );
  }
}