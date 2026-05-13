import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/product_provider.dart';
import '../widgets/product_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final productProvider = context.watch<ProductProvider>();

    return Scaffold(
      backgroundColor: const Color(0xffFBF7F0),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: RefreshIndicator(
              color: const Color(0xff1E1A17),
              onRefresh: productProvider.loadProducts,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 115),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 120,
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(26),
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xff1E1A17),
                            Color(0xff6B4E2E),
                          ],
                        ),
                      ),
                      child: const Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            "متجر عطور",
                            maxLines: 1,
                            style: TextStyle(
                              color: Color(0xffD4AF37),
                              fontSize: 34,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    if (productProvider.isOffline)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xffF3E8D8),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Text(
                          "أنت بدون إنترنت، يتم عرض آخر بيانات محفوظة فقط",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xff1E1A17),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    if (productProvider.isLoading)
                      const SizedBox(
                        height: 360,
                        child: Center(
                          child: CircularProgressIndicator(
                            color: Color(0xff1E1A17),
                          ),
                        ),
                      )
                    else if (productProvider.error != null)
                      SizedBox(
                        height: 360,
                        child: Center(
                          child: Text(
                            productProvider.error!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.black54,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      )
                    else
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: productProvider.products.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.52,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 18,
                        ),
                        itemBuilder: (context, index) {
                          return ProductCard(
                            product: productProvider.products[index],
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}