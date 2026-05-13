import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../providers/product_provider.dart';
import 'checkout_page.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  void showOfflineMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("لا يمكنك تعديل السلة بدون إنترنت"),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final productProvider = context.watch<ProductProvider>();
    final isOffline = productProvider.isOffline;

    return Scaffold(
      backgroundColor: const Color(0xffFBF7F0),
      appBar: AppBar(
        title: const Text(
          "السلة",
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
          child: cart.items.isEmpty
              ? const Center(
                  child: Text(
                    "السلة فارغة",
                    style: TextStyle(fontSize: 18, color: Colors.black45),
                  ),
                )
              : Column(
                  children: [
                    if (isOffline)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.fromLTRB(22, 8, 22, 8),
                        decoration: BoxDecoration(
                          color: const Color(0xffF3E8D8),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Text(
                          "أنت بدون إنترنت، يمكنك مشاهدة السلة فقط",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xff1E1A17),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.fromLTRB(22, 18, 22, 12),
                        itemCount: cart.items.length,
                        itemBuilder: (context, index) {
                          final item = cart.items[index];

                          return Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.07),
                                  blurRadius: 18,
                                  offset: const Offset(0, 10),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(18),
                                  child: CachedNetworkImage(
                                    imageUrl: item.product.image,
                                    width: 92,
                                    height: 92,
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) {
                                      return Container(
                                        width: 92,
                                        height: 92,
                                        color: const Color(0xffF3E8D8),
                                      );
                                    },
                                    errorWidget: (context, url, error) {
                                      return Container(
                                        width: 92,
                                        height: 92,
                                        color: const Color(0xffF3E8D8),
                                        child: const Icon(
                                          Icons.image_not_supported,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.product.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.w900,
                                          color: Color(0xff1E1A17),
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        "\$${item.product.price.toStringAsFixed(0)}",
                                        style: const TextStyle(
                                          color: Color(0xffC89B3C),
                                          fontSize: 16,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              if (isOffline) {
                                                showOfflineMessage(context);
                                                return;
                                              }

                                              cart.decrease(item.product);
                                            },
                                            child: Icon(
                                              Icons.remove_circle_outline,
                                              color: isOffline
                                                  ? Colors.grey
                                                  : const Color(0xff1E1A17),
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                            ),
                                            child: Text(
                                              "${item.quantity}",
                                              style: const TextStyle(
                                                fontSize: 17,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xff1E1A17),
                                              ),
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              if (isOffline) {
                                                showOfflineMessage(context);
                                                return;
                                              }

                                              cart.increase(item.product);
                                            },
                                            child: Icon(
                                              Icons.add_circle_outline,
                                              color: isOffline
                                                  ? Colors.grey
                                                  : const Color(0xffC89B3C),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    if (isOffline) {
                                      showOfflineMessage(context);
                                      return;
                                    }

                                    cart.remove(item.product);
                                  },
                                  icon: Icon(
                                    Icons.delete_outline,
                                    color: isOffline
                                        ? Colors.grey
                                        : const Color(0xff8A1F1F),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(22, 0, 22, 18),
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Column(
                        children: [
                          priceRow("المجموع الفرعي", cart.subtotal),
                          const SizedBox(height: 10),
                          priceRow("الشحن", cart.shipping),
                          const Divider(height: 26),
                          priceRow("الإجمالي", cart.total, isTotal: true),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            height: 58,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isOffline
                                    ? Colors.grey
                                    : const Color(0xff1E1A17),
                                foregroundColor: const Color(0xffD4AF37),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(22),
                                ),
                              ),
                              onPressed: () {
                                if (isOffline) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "لا يمكنك إتمام الطلب بدون إنترنت",
                                      ),
                                    ),
                                  );
                                  return;
                                }

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const CheckoutPage(),
                                  ),
                                );
                              },
                              child: const Text(
                                "إتمام الطلب",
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
                  ],
                ),
        ),
      ),
    );
  }

  Widget priceRow(String title, double value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 20 : 16,
            fontWeight: isTotal ? FontWeight.w900 : FontWeight.normal,
            color: const Color(0xff1E1A17),
          ),
        ),
        Text(
          "\$${value.toStringAsFixed(0)}",
          style: TextStyle(
            fontSize: isTotal ? 20 : 16,
            color: isTotal ? const Color(0xffC89B3C) : Colors.black,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}