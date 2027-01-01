
import 'package:flutter/foundation.dart';
import '../models/product.dart';

class CartItem {
  final Product product;
  final String shade;
  int quantity;

  CartItem({
    required this.product,
    required this.shade,
    this.quantity = 1,
  });
}

// Thông tin một đơn hàng đã đặt
class StoreOrder {
  final String id;
  final String customer;
  final String phone;
  final String address;
  final String payment;
  final String note;
  final double total;
  final int itemCount;
  final DateTime createdAt;
  String status;

  StoreOrder({
    required this.id,
    required this.customer,
    required this.phone,
    required this.address,
    required this.payment,
    required this.note,
    required this.total,
    required this.itemCount,
    required this.createdAt,
    this.status = 'Chờ xác nhận',
  });
}

class CartService extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  // Lưu các đơn hàng đã đặt trong phiên ứng dụng
  final List<StoreOrder> _orders = [];

  int _orderNumber = 1;

  Map<String, CartItem> get items => Map.unmodifiable(_items);

  List<StoreOrder> get orders => List.unmodifiable(_orders);

  int get totalQuantity =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => _items.values.fold(
        0,
        (sum, item) => sum + item.product.price * item.quantity,
      );

  // Thêm sản phẩm
  void addToCart(
    Product product,
    String shade, {
    int quantity = 1,
  }) {
    final key = '${product.id}_$shade';

    if (_items.containsKey(key)) {
      _items[key]!.quantity += quantity;
    } else {
      _items[key] = CartItem(
        product: product,
        shade: shade,
        quantity: quantity,
      );
    }

    notifyListeners();
  }

  // Tăng số lượng
  void increaseQuantity(String key) {
    final item = _items[key];
    if (item == null) return;

    item.quantity++;
    notifyListeners();
  }

  // Giảm số lượng
  void decreaseQuantity(String key) {
    final item = _items[key];
    if (item == null) return;

    item.quantity--;

    if (item.quantity <= 0) {
      _items.remove(key);
    }

    notifyListeners();
  }

  // Xóa sản phẩm
  void removeItem(String key) {
    _items.remove(key);
    notifyListeners();
  }

  // TẠO ĐƠN HÀNG SAU KHI ĐẶT HÀNG THÀNH CÔNG
  StoreOrder createOrder({
    required String customer,
    required String phone,
    required String address,
    required String payment,
    String note = '',
  }) {
    final shipping = totalPrice >= 500000 ? 0.0 : 25000.0;

    final order = StoreOrder(
      id: '#GU-${_orderNumber.toString().padLeft(4, '0')}',
      customer: customer,
      phone: phone,
      address: address,
      payment: payment,
      note: note,
      total: totalPrice + shipping,
      itemCount: totalQuantity,
      createdAt: DateTime.now(),
    );

    _orderNumber++;
    _orders.insert(0, order);

    notifyListeners();

    return order;
  }

  // Xóa giỏ hàng sau khi đặt thành công
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
