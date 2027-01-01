
import 'package:flutter/material.dart';

import 'api.dart';
import 'models/product.dart';
// ignore: unused_import
import 'chitietsp.dart';
import 'giohang.dart';
import 'giaodien_profile.dart';
import 'giaodienemily.dart';
import 'sanpham.dart';
import 'tongquan.dart';
import 'services/cart_service.dart';
import 'widgets/bottom_nav.dart';
import 'widgets/product_card.dart';

const Color primaryColor = Color(0xFFD66B87);
const Color lightPink = Color(0xFFFCE4EC);

class MainScreen extends StatefulWidget {
  final CartService cartService;
  final VoidCallback onLogout;
  final Map<String, dynamic> userProfile;

  const MainScreen({
    super.key,
    required this.cartService,
    required this.onLogout,
    required this.userProfile,
  });

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _index = 0;

  // THÊM SẢN PHẨM VÀO GIỎ HÀNG
  void _add(Product product, String shade, int quantity) {
    widget.cartService.addToCart(
      product,
      shade,
      quantity: quantity,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Đã thêm sản phẩm vào giỏ hàng'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        onAdd: _add,
        onSeeAll: () {
          setState(() {
            _index = 1;
          });
        },
      ),

      ProductScreen(
        onAdd: _add,
      ),

      OverviewScreen(
        cartService: widget.cartService,
      ),

      CartScreen(
        cartService: widget.cartService,
      ),

      ProfileScreen(
        cartCount: widget.cartService.totalQuantity,
        userProfile: widget.userProfile,
        onLogout: widget.onLogout,
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: pages,
      ),

      // THANH MENU DƯỚI
      bottomNavigationBar: AnimatedBuilder(
        animation: widget.cartService,
        builder: (context, _) {
          return StoreBottomNav(
            currentIndex: _index,
            cartCount: widget.cartService.totalQuantity,
            onTap: (value) {
              setState(() {
                _index = value;
              });
            },
          );
        },
      ),
    );
  }
}

// ======================================================
// TRANG CHỦ
// ======================================================

class HomeScreen extends StatelessWidget {
  final void Function(Product, String, int) onAdd;
  final VoidCallback onSeeAll;

  const HomeScreen({
    super.key,
    required this.onAdd,
    required this.onSeeAll,
  });

  // MỞ HỒ SƠ HỆ THỐNG EMILY
  void _openEmilyProfile(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const EmilyProfileScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final featured = ApiService.products.take(8).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8FB),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 20),
          children: [
            // ==========================================
            // THANH TRÊN: LOGO VÀ HỒ SƠ EMILY
            // ==========================================

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 12, 8),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'GlowUp',
                      style: TextStyle(
                        color: primaryColor,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),

                  // NÚT HỒ SƠ HỆ THỐNG EMILY
                  IconButton(
                    tooltip: 'Hồ sơ hệ thống',
                    onPressed: () {
                      _openEmilyProfile(context);
                    },
                    icon: const Icon(
                      Icons.account_circle,
                      color: primaryColor,
                      size: 34,
                    ),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Mỹ phẩm dành cho vẻ đẹp của bạn',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 13,
                ),
              ),
            ),

            const SizedBox(height: 18),

            // ==========================================
            // BANNER
            // ==========================================

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: lightPink,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ƯU ĐÃI HÔM NAY',
                      style: TextStyle(
                        color: primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      'Chăm sóc và làm đẹp\nmỗi ngày cùng GlowUp',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        height: 1.4,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      'Khám phá các sản phẩm yêu thích của bạn.',
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 22),

            // ==========================================
            // DANH MỤC SẢN PHẨM
            // ==========================================

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Danh mục sản phẩm',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _category(
                    context,
                    'Môi',
                    Icons.face_retouching_natural,
                  ),

                  _category(
                    context,
                    'Mặt',
                    Icons.face,
                  ),

                  _category(
                    context,
                    'Mắt',
                    Icons.remove_red_eye_outlined,
                  ),

                  _category(
                    context,
                    'Dụng cụ',
                    Icons.brush_outlined,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ==========================================
            // SẢN PHẨM NỔI BẬT
            // ==========================================

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Sản phẩm nổi bật',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  TextButton(
                    onPressed: onSeeAll,
                    child: const Text(
                      'Xem tất cả',
                      style: TextStyle(
                        color: primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Vuốt sang trái hoặc phải để xem thêm sản phẩm',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ),

            const SizedBox(height: 12),

            // DANH SÁCH SẢN PHẨM LƯỚT NGANG
            SizedBox(
              height: 285,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                itemCount: featured.length,
                separatorBuilder: (context, index) {
                  return const SizedBox(width: 12);
                },
                itemBuilder: (context, index) {
                  return SizedBox(
                    width: 175,
                    child: ProductCard(
                      product: featured[index],
                      onAdd: onAdd,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // NÚT XEM TẤT CẢ
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: OutlinedButton(
                onPressed: onSeeAll,
                style: OutlinedButton.styleFrom(
                  foregroundColor: primaryColor,
                  side: const BorderSide(
                    color: primaryColor,
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'XEM TẤT CẢ SẢN PHẨM',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // Ô DANH MỤC
  // ==========================================

  Widget _category(
    BuildContext context,
    String title,
    IconData icon,
  ) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CategoryProductsPage(
              category: title,
              onAdd: onAdd,
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 78,
        padding: const EdgeInsets.symmetric(
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: const Color(0xFFF2D8E0),
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: primaryColor,
              size: 25,
            ),

            const SizedBox(height: 6),

            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================
// TRANG SẢN PHẨM THEO DANH MỤC
// ======================================================

class CategoryProductsPage extends StatelessWidget {
  final String category;
  final void Function(Product, String, int) onAdd;

  const CategoryProductsPage({
    super.key,
    required this.category,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final products = ApiService.products
        .where((product) => product.category == category)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Danh mục $category'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),

      body: products.isEmpty
          ? const Center(
              child: Text(
                'Chưa có sản phẩm trong danh mục này',
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: products.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: .68,
              ),
              itemBuilder: (context, index) {
                return ProductCard(
                  product: products[index],
                  onAdd: onAdd,
                );
              },
            ),
    );
  }
}
