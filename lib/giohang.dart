import 'package:flutter/material.dart';
import 'services/cart_service.dart';
import 'widgets/product_card.dart';
import 'counter.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  final CartService cartService;

  const CartScreen({super.key, required this.cartService});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: cartService,
      builder: (context, _) {
        final entries = cartService.items.entries.toList();
        final shipping = cartService.totalPrice >= 500000 ? 0.0 : 25000.0;

        return SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Giỏ hàng',
                        style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Text(
                      '${cartService.totalQuantity} sản phẩm',
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: entries.isEmpty
                    ? const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.shopping_cart_outlined, size: 65, color: Color(0xFFD66B87)),
                            SizedBox(height: 12),
                            Text('Giỏ hàng đang trống', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                            SizedBox(height: 5),
                            Text('Hãy chọn sản phẩm bạn yêu thích.', style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: entries.length,
                        itemBuilder: (context, index) {
                          final entry = entries[index];
                          final item = entry.value;
                          return Card(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: SizedBox(
                                      width: 85,
                                      height: 95,
                                      child: ProductImage(url: item.product.imageUrl, height: 95),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(item.product.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                                        const SizedBox(height: 5),
                                        Text('Màu: ${item.shade}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                        const SizedBox(height: 5),
                                        Text(formatMoney(item.product.price), style: const TextStyle(color: Color(0xFFD66B87), fontWeight: FontWeight.bold)),
                                        QuantityCounter(
                                          quantity: item.quantity,
                                          onDecrease: () => cartService.decreaseQuantity(entry.key),
                                          onIncrease: () => cartService.increaseQuantity(entry.key),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Xóa sản phẩm',
                                    onPressed: () => cartService.removeItem(entry.key),
                                    icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
              if (entries.isNotEmpty)
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    border: Border(top: BorderSide(color: Color(0xFFF0E5E8))),
                  ),
                  child: Column(
                    children: [
                      _row('Tạm tính', formatMoney(cartService.totalPrice)),
                      const SizedBox(height: 7),
                      _row('Vận chuyển', shipping == 0 ? 'Miễn phí' : formatMoney(shipping)),
                      const Divider(height: 22),
                      _row(
                        'Tổng thanh toán',
                        formatMoney(cartService.totalPrice + shipping),
                        bold: true,
                      ),
                      if (cartService.totalPrice < 500000)
                        const Padding(
                          padding: EdgeInsets.only(top: 7),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Miễn phí vận chuyển cho đơn từ 500.000đ',
                              style: TextStyle(fontSize: 11, color: Colors.grey),
                            ),
                          ),
                        ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CheckoutScreen(cartService: cartService),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFD66B87),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: const Text('TIẾN HÀNH THANH TOÁN'),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _row(String title, String value, {bool bold = false}) {
    return Row(
      children: [
        Expanded(
          child: Text(title, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: bold ? FontWeight.bold : FontWeight.w500,
            color: bold ? const Color(0xFFD66B87) : Colors.black87,
            fontSize: bold ? 17 : 14,
          ),
        ),
      ],
    );
  }
}