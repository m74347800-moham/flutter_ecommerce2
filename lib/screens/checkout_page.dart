import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../providers/product_provider.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final productProvider = context.watch<ProductProvider>();
    final isOffline = productProvider.isOffline;

    return Scaffold(
      backgroundColor: const Color(0xffFBF7F0),
      appBar: AppBar(
        title: const Text(
          "الدفع",
          style: TextStyle(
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
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isOffline)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 18),
                    decoration: BoxDecoration(
                      color: const Color(0xffF3E8D8),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text(
                      "أنت بدون إنترنت، لا يمكنك تأكيد الطلب",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xff1E1A17),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                const Text(
                  "ملخص الطلب",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w900,
                    color: Color(0xff1E1A17),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "عدد المنتجات: ${cart.count}",
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 10),
                Text(
                  "الإجمالي: \$${cart.total.toStringAsFixed(0)}",
                  style: const TextStyle(
                    fontSize: 22,
                    color: Color(0xffC89B3C),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton(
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
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "لا يمكنك تأكيد الطلب بدون إنترنت",
                            ),
                          ),
                        );
                        return;
                      }

                      cart.clear();

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("تم تأكيد الطلب بنجاح"),
                        ),
                      );

                      Navigator.pop(context);
                    },
                    child: const Text(
                      "تأكيد الطلب",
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