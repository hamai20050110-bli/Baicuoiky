
import 'package:flutter/material.dart';
import 'models/product.dart';
import 'widgets/product_card.dart';

const Color detailPink = Color(0xFF92245E);
const Color detailRed = Color(0xFFE56B6B);
const Color detailBackground = Color(0xFFFFF8FC);

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  final void Function(Product, String, int) onAdd;

  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.onAdd,
  });

  @override
  State<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _selectedShade = 0;
  int _quantity = 1;

  String get selectedShade {
    final shades = widget.product.shades;
    if (shades.isEmpty) return 'Mặc định';

    return shades[_selectedShade];
  }

  void _addToCart({bool buyNow = false}) {
    widget.onAdd(
      widget.product,
      selectedShade,
      _quantity,
    );

    if (!mounted) return;

    if (buyNow) {
      // Thêm sản phẩm rồi quay lại trang trước.
      // Người dùng có thể mở mục Giỏ hàng ở thanh menu.
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Đã thêm sản phẩm! Hãy mở Giỏ hàng để đặt mua.',
          ),
          backgroundColor: detailPink,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đã thêm sản phẩm vào giỏ hàng'),
          backgroundColor: detailPink,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      backgroundColor: detailBackground,

      appBar: AppBar(
        title: const Text(
          'Chi tiết sản phẩm',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: detailBackground,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),

      // NỘI DUNG CHI TIẾT
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
        children: [
          // ẢNH SẢN PHẨM
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: ProductImage(
              url: product.imageUrl,
              height: 300,
            ),
          ),

          const SizedBox(height: 20),

          // THƯƠNG HIỆU VÀ ĐÁNH GIÁ
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4E2EB),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  product.category,
                  style: const TextStyle(
                    color: detailPink,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const Spacer(),

              const Icon(
                Icons.star,
                color: Colors.amber,
                size: 21,
              ),

              const SizedBox(width: 4),

              Text(
                '${product.rating}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),

              const Text(
                ' (Đánh giá)',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Text(
            product.brand,
            style: const TextStyle(
              color: detailPink,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 5),

          // TÊN SẢN PHẨM
          Text(
            product.name,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF25232A),
            ),
          ),

          const SizedBox(height: 12),

          // GIÁ
          Text(
            formatMoney(product.price),
            style: const TextStyle(
              color: detailRed,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Divider(height: 30),

          // CHỌN MÀU SẮC
          const Text(
            'Màu sắc',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 14),

          if (product.shades.isEmpty)
            const Text(
              'Sản phẩm không có lựa chọn màu sắc.',
              style: TextStyle(color: Colors.grey),
            )
          else
            Wrap(
              spacing: 13,
              runSpacing: 12,
              children: List.generate(
                product.shades.length,
                (index) {
                  final selected = _selectedShade == index;

                  final color = index < product.shadeColors.length
                      ? Color(product.shadeColors[index])
                      : Colors.grey;

                  return InkWell(
                    onTap: () {
                      setState(() {
                        _selectedShade = index;
                      });
                    },
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: selected
                              ? detailPink
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: CircleAvatar(
                        radius: 17,
                        backgroundColor: color,
                      ),
                    ),
                  );
                },
              ),
            ),

          if (product.shades.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Màu đang chọn: $selectedShade',
              style: const TextStyle(
                color: detailPink,
                fontSize: 13,
              ),
            ),
          ],

          const SizedBox(height: 25),

          // SỐ LƯỢNG
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Số lượng',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F0F0),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: _quantity > 1
                          ? () {
                              setState(() {
                                _quantity--;
                              });
                            }
                          : null,
                      icon: const Icon(Icons.remove),
                    ),

                    SizedBox(
                      width: 30,
                      child: Text(
                        '$_quantity',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        setState(() {
                          _quantity++;
                        });
                      },
                      icon: const Icon(
                        Icons.add,
                        color: detailPink,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const Divider(height: 30),

          // MÔ TẢ SẢN PHẨM
          const Text(
            'Mô tả sản phẩm',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            product.description,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black54,
              height: 1.7,
            ),
          ),

          const SizedBox(height: 18),

          _detailRow(
            'Dung tích / Khối lượng',
            product.volume,
          ),

          _detailRow(
            'Hiệu ứng',
            product.finish,
          ),

          _detailRow(
            'Loại da',
            product.skinType,
          ),

          const SizedBox(height: 15),
        ],
      ),

      // HAI NÚT CỐ ĐỊNH DƯỚI MÀN HÌNH
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 13, 16, 13),
          decoration: BoxDecoration(
            color: detailBackground,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 10,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: Row(
            children: [
              // THÊM GIỎ HÀNG
              Expanded(
                child: SizedBox(
                  height: 53,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _addToCart();
                    },
                    icon: const Icon(
                      Icons.add_shopping_cart,
                      size: 19,
                    ),
                    label: const Text(
                      'Thêm giỏ hàng',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: detailPink,
                      side: const BorderSide(
                        color: detailPink,
                        width: 1.5,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // MUA NGAY
              Expanded(
                child: SizedBox(
                  height: 53,
                  child: ElevatedButton(
                    onPressed: () {
                      _addToCart(buyNow: true);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: detailPink,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
                      ),
                    ),
                    child: const Text(
                      'Mua ngay',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // THÔNG TIN CHI TIẾT
  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
