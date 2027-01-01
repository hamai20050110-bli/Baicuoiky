
import 'package:flutter/material.dart';

import 'api.dart';
import 'services/cart_service.dart';
import 'widgets/product_card.dart';

const Color overviewBlue = Color(0xFF243F91);
const Color overviewPink = Color(0xFFD66B87);
const Color overviewBackground = Color(0xFFFFF8FC);

class OverviewScreen extends StatelessWidget {
  final CartService cartService;

  const OverviewScreen({
    super.key,
    required this.cartService,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: cartService,
      builder: (context, child) {
        final products = ApiService.products;

        final categories = products
            .map((product) => product.category)
            .toSet()
            .length;

        final orders = cartService.orders;
        final recentOrders = orders.take(5).toList();

        return Scaffold(
          backgroundColor: overviewBackground,

          appBar: AppBar(
            backgroundColor: overviewBlue,
            foregroundColor: Colors.white,
            centerTitle: true,
            automaticallyImplyLeading: false,
            title: const Text(
              'Tổng quan GlowUp',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          body: ListView(
            padding: const EdgeInsets.all(18),
            children: [
              const SizedBox(height: 12),

              // 4 Ô THỐNG KÊ
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 16,
                mainAxisSpacing: 18,
                childAspectRatio: 1.08,
                children: [
                  _statCard(
                    icon: Icons.shopping_bag_outlined,
                    value: '${products.length}',
                    title: 'Tổng sản phẩm',
                    iconColor: Colors.blue,
                    iconBackground: const Color(0xFFDCEBFF),
                  ),

                  _statCard(
                    icon: Icons.category_outlined,
                    value: '$categories',
                    title: 'Danh mục mỹ phẩm',
                    iconColor: Colors.green,
                    iconBackground: const Color(0xFFDDF1E2),
                  ),

                  _statCard(
                    icon: Icons.shopping_cart_outlined,
                    value: '${cartService.totalQuantity}',
                    title: 'Trong giỏ hàng',
                    iconColor: Colors.orange,
                    iconBackground: const Color(0xFFFFE9CC),
                  ),

                  _statCard(
                    icon: Icons.payments_outlined,
                    value: formatMoney(cartService.totalPrice),
                    title: 'Tiền trong giỏ',
                    iconColor: Colors.purple,
                    iconBackground: const Color(0xFFEEDDF5),
                  ),
                ],
              ),

              const SizedBox(height: 35),

              // ĐƠN HÀNG GẦN ĐÂY
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Đơn hàng gần đây',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Text(
                    '${orders.length} đơn hàng',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F3F8),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.grey.shade200,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.07),
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),

                child: recentOrders.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(25),
                        child: Column(
                          children: [
                            Icon(
                              Icons.receipt_long_outlined,
                              size: 45,
                              color: overviewPink,
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Chưa có đơn hàng nào',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Đơn hàng sẽ xuất hiện ở đây sau khi bạn đặt mua mỹ phẩm.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      )
                    : Column(
                        children: List.generate(
                          recentOrders.length,
                          (index) {
                            final order = recentOrders[index];

                            return Column(
                              children: [
                                _orderItem(
                                  id: order.id,
                                  customer: order.customer,
                                  status: order.status,
                                  total: order.total,
                                  itemCount: order.itemCount,
                                ),

                                if (index < recentOrders.length - 1)
                                  Divider(
                                    height: 1,
                                    thickness: 1,
                                    color: Colors.grey.shade300,
                                  ),
                              ],
                            );
                          },
                        ),
                      ),
              ),

              const SizedBox(height: 30),

              // DANH MỤC MỸ PHẨM
              const Text(
                'Danh mục mỹ phẩm',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              _categoryItem(
                icon: Icons.face_retouching_natural,
                name: 'Môi',
                count: products
                    .where((p) => p.category == 'Môi')
                    .length,
                background: const Color(0xFFFCE0E8),
                iconColor: overviewPink,
              ),

              _categoryItem(
                icon: Icons.face,
                name: 'Mặt',
                count: products
                    .where((p) => p.category == 'Mặt')
                    .length,
                background: const Color(0xFFFFEBD5),
                iconColor: Colors.deepOrange,
              ),

              _categoryItem(
                icon: Icons.remove_red_eye_outlined,
                name: 'Mắt',
                count: products
                    .where((p) => p.category == 'Mắt')
                    .length,
                background: const Color(0xFFEDE0F7),
                iconColor: Colors.purple,
              ),

              _categoryItem(
                icon: Icons.brush_outlined,
                name: 'Dụng cụ',
                count: products
                    .where((p) => p.category == 'Dụng cụ')
                    .length,
                background: const Color(0xFFDCEBFF),
                iconColor: Colors.blue,
              ),

              const SizedBox(height: 25),

              // THÔNG TIN CỬA HÀNG
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F3F8),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.spa_outlined,
                      color: overviewPink,
                      size: 35,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'GLOWUP MAKEUP STORE',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: overviewPink,
                        letterSpacing: 1,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Chăm sóc vẻ đẹp của bạn mỗi ngày',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  // Ô THỐNG KÊ
  Widget _statCard({
    required IconData icon,
    required String value,
    required String title,
    required Color iconColor,
    required Color iconBackground,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F3F8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 26,
            ),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  value,
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF24212A),
                  ),
                ),
              ),
            ),
          ),

          Text(
            title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  // ĐƠN HÀNG GẦN ĐÂY
  Widget _orderItem({
    required String id,
    required String customer,
    required String status,
    required double total,
    required int itemCount,
  }) {
    Color statusColor;
    Color statusBackground;

    switch (status) {
      case 'Đã giao':
        statusColor = Colors.green;
        statusBackground = const Color(0xFFE1F1E5);
        break;

      case 'Đang giao':
        statusColor = Colors.blue;
        statusBackground = const Color(0xFFDDEBFA);
        break;

      case 'Đã hủy':
        statusColor = Colors.redAccent;
        statusBackground = const Color(0xFFFFE1E1);
        break;

      default:
        statusColor = Colors.orange;
        statusBackground = const Color(0xFFFFEBD5);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 17,
      ),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: const Color(0xFFFCE0E8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.receipt_long,
              color: overviewPink,
              size: 25,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  id,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  customer,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  '$itemCount sản phẩm',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  formatMoney(total),
                  style: const TextStyle(
                    color: Color(0xFFE56B6B),
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 5),

          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 9,
                vertical: 7,
              ),
              decoration: BoxDecoration(
                color: statusBackground,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                status,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // DANH MỤC
  Widget _categoryItem({
    required IconData icon,
    required String name,
    required int count,
    required Color background,
    required Color iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 13,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 21,
            backgroundColor: background,
            child: Icon(
              icon,
              color: iconColor,
              size: 22,
            ),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Text(
              'Mỹ phẩm $name',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),

          Text(
            '$count sản phẩm',
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),

          const Icon(
            Icons.chevron_right,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
