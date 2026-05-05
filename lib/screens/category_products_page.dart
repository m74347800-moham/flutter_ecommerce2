import 'package:flutter/material.dart';

import '../data/products_data.dart';
import '../widgets/product_card.dart';

class CategoryProductsPage extends StatelessWidget {
  final String category;

  const CategoryProductsPage({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final categoryProducts =
        products.where((product) => product.category == category).toList();

    return Scaffold(
      backgroundColor: const Color(0xffFBF7F0),
      appBar: AppBar(
        title: Text(
          category,
          style: const TextStyle(
            color: Color(0xff1E1A17),
            fontWeight: FontWeight.w900,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xffFBF7F0),
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xff1E1A17)),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: GridView.builder(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 110),
            itemCount: categoryProducts.length,
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.62,
              crossAxisSpacing: 18,
              mainAxisSpacing: 22,
            ),
            itemBuilder: (context, index) {
              return ProductCard(product: categoryProducts[index]);
            },
          ),
        ),
      ),
    );
  }
}