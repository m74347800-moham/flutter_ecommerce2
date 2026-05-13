import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/product_provider.dart';
import '../widgets/product_card.dart';

class CategoryProductsPage extends StatelessWidget {
  final String category;

  const CategoryProductsPage({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();

    final categoryProducts = provider.products.where((product) {
      return product.category == category;
    }).toList();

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
        iconTheme: const IconThemeData(
          color: Color(0xff1E1A17),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: RefreshIndicator(
            color: const Color(0xff1E1A17),
            onRefresh: provider.loadProducts,
            child: categoryProducts.isEmpty
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(22, 180, 22, 110),
                    children: const [
                      Center(
                        child: Text(
                          "لا توجد منتجات في هذا القسم",
                          style: TextStyle(
                            color: Colors.black45,
                            fontSize: 17,
                          ),
                        ),
                      ),
                    ],
                  )
                : GridView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(22, 18, 22, 110),
                    itemCount: categoryProducts.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.52,
                      crossAxisSpacing: 18,
                      mainAxisSpacing: 22,
                    ),
                    itemBuilder: (context, index) {
                      return ProductCard(
                        product: categoryProducts[index],
                      );
                    },
                  ),
          ),
        ),
      ),
    );
  }
}