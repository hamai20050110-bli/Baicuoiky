import 'package:flutter/material.dart';
import '../chitietsp.dart';
import '../models/product.dart';

const Color storePink = Color(0xFFD66B87);
const Color storeLightPink = Color(0xFFFCE4EC);

String formatMoney(num price) {
  final value = price.round().toString();
  final buffer = StringBuffer();
  for (int i = 0; i < value.length; i++) {
    buffer.write(value[i]);
    final remaining = value.length - i - 1;
    if (remaining > 0 && remaining % 3 == 0) {
      buffer.write('.');
    }
  }
  return '${buffer.toString()} đ';
}

class ProductImage extends StatelessWidget {
  final String url;
  final double height;

  const ProductImage({
    super.key,
    required this.url,
    this.height = 170,
  });

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: double.infinity,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        height: height,
        color: storeLightPink,
        alignment: Alignment.center,
        child: const Icon(Icons.image_not_supported_outlined, size: 42, color: storePink),
      ),
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          height: height,
          color: storeLightPink,
          alignment: Alignment.center,
          child: const CircularProgressIndicator(color: storePink),
        );
      },
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;
  final void Function(Product, String, int) onAdd;

  const ProductCard({
    super.key,
    required this.product,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(
              product: product,
              onAdd: onAdd,
            ),
          ),
        );
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        margin: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ProductImage(url: product.imageUrl, height: 180),
            ),
            Padding(
              padding: const EdgeInsets.all(9),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.brand,
                    style: const TextStyle(
                      color: storePink,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 14),
                      const SizedBox(width: 3),
                      Text('${product.rating}', style: const TextStyle(fontSize: 11)),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    formatMoney(product.price),
                    style: const TextStyle(
                      color: storePink,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}