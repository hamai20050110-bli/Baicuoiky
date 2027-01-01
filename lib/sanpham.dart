import 'package:flutter/material.dart';
import 'api.dart';
import 'models/product.dart';
import 'widgets/product_card.dart';

class ProductScreen extends StatefulWidget {
  final void Function(Product, String, int) onAdd;

  const ProductScreen({super.key, required this.onAdd});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _category = 'Tất cả';
  String _sort = 'Mặc định';

  final List<String> _categories = [
    'Tất cả',
    'Môi',
    'Mặt',
    'Mắt',
    'Dụng cụ',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final keyword = _searchController.text.trim().toLowerCase();

    final products = ApiService.products.where((product) {
      final matchCategory =
          _category == 'Tất cả' || product.category == _category;
      final matchSearch = product.name.toLowerCase().contains(keyword) ||
          product.brand.toLowerCase().contains(keyword);
      return matchCategory && matchSearch;
    }).toList();

    if (_sort == 'Giá thấp đến cao') {
      products.sort((a, b) => a.price.compareTo(b.price));
    } else if (_sort == 'Giá cao đến thấp') {
      products.sort((a, b) => b.price.compareTo(a.price));
    } else if (_sort == 'Đánh giá cao') {
      products.sort((a, b) => b.rating.compareTo(a.rating));
    }

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 18, 16, 12),
            child: Text(
              'Cửa hàng mỹ phẩm',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Bạn đang tìm sản phẩm nào?',
                prefixIcon: const Icon(Icons.search, color: Color(0xFFD66B87)),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                        icon: const Icon(Icons.close),
                      ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey.shade200),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 42,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = _categories[index];
                final selected = _category == category;
                return ChoiceChip(
                  label: Text(category),
                  selected: selected,
                  onSelected: (_) => setState(() => _category = category),
                  selectedColor: const Color(0xFFFCE4EC),
                  labelStyle: TextStyle(
                    color: selected ? const Color(0xFFD66B87) : Colors.black87,
                    fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  ),
                  side: BorderSide(
                    color: selected
                        ? const Color(0xFFD66B87)
                        : Colors.grey.shade300,
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 5),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${products.length} sản phẩm',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Text('Sắp xếp: ', style: TextStyle(fontSize: 12)),
                DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _sort,
                    isDense: true,
                    items: const [
                      DropdownMenuItem(value: 'Mặc định', child: Text('Mặc định')),
                      DropdownMenuItem(value: 'Giá thấp đến cao', child: Text('Giá thấp')),
                      DropdownMenuItem(value: 'Giá cao đến thấp', child: Text('Giá cao')),
                      DropdownMenuItem(value: 'Đánh giá cao', child: Text('Đánh giá')),
                    ],
                    onChanged: (value) => setState(() => _sort = value ?? 'Mặc định'),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: products.isEmpty
                ? const Center(
                    child: Text(
                      'Không tìm thấy sản phẩm phù hợp.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    itemCount: products.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: .68,
                    ),
                    itemBuilder: (context, index) => ProductCard(
                      product: products[index],
                      onAdd: widget.onAdd,
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
