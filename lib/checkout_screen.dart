import 'package:flutter/material.dart';
import 'services/cart_service.dart';
import 'widgets/product_card.dart';

class CheckoutScreen extends StatefulWidget {
  final CartService cartService;

  const CheckoutScreen({super.key, required this.cartService});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _note = TextEditingController();

  String _payment = 'Thanh toán khi nhận hàng';
  bool _submitting = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _address.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = widget.cartService;
    final shipping = cart.totalPrice >= 500000 ? 0.0 : 25000.0;
    final total = cart.totalPrice + shipping;

    return Scaffold(
      appBar: AppBar(title: const Text('Thông tin đặt hàng')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _sectionTitle('1. Thông tin người nhận'),
            const SizedBox(height: 10),
            _field(_name, 'Họ và tên người nhận', Icons.person_outline),
            const SizedBox(height: 12),
            _field(
              _phone,
              'Số điện thoại',
              Icons.phone_outlined,
              keyboard: TextInputType.phone,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Vui lòng nhập số điện thoại';
                }
                if (value.trim().length < 9) return 'Số điện thoại chưa hợp lệ';
                return null;
              },
            ),
            const SizedBox(height: 12),
            _field(
              _address,
              'Địa chỉ nhận hàng',
              Icons.location_on_outlined,
              maxLines: 2,
            ),
            const SizedBox(height: 12),
            _field(
              _note,
              'Ghi chú (không bắt buộc)',
              Icons.note_alt_outlined,
              maxLines: 2,
              requiredField: false,
            ),
            const SizedBox(height: 22),
            _sectionTitle('2. Phương thức thanh toán'),
            const SizedBox(height: 8),
            Card(
              child: RadioListTile<String>(
                value: 'Thanh toán khi nhận hàng',
                groupValue: _payment,
                activeColor: const Color(0xFFD66B87),
                onChanged: (value) => setState(() => _payment = value!),
                title: const Text('Thanh toán khi nhận hàng (COD)'),
                subtitle: const Text('Thanh toán tiền mặt khi nhận sản phẩm'),
              ),
            ),
            Card(
              child: RadioListTile<String>(
                value: 'Chuyển khoản ngân hàng (mô phỏng)',
                groupValue: _payment,
                activeColor: const Color(0xFFD66B87),
                onChanged: (value) => setState(() => _payment = value!),
                title: const Text('Chuyển khoản ngân hàng'),
                subtitle: const Text('Chức năng mô phỏng, chưa kết nối ngân hàng'),
              ),
            ),
            const SizedBox(height: 22),
            _sectionTitle('3. Đơn hàng của bạn'),
            const SizedBox(height: 8),
            ...cart.items.values.map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 7),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${item.product.name} (${item.shade}) x ${item.quantity}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(formatMoney(item.product.price * item.quantity)),
                  ],
                ),
              ),
            ),
            const Divider(height: 22),
            _priceRow('Tạm tính', formatMoney(cart.totalPrice)),
            const SizedBox(height: 8),
            _priceRow(
              'Phí vận chuyển',
              shipping == 0 ? 'Miễn phí' : formatMoney(shipping),
            ),
            const SizedBox(height: 10),
            _priceRow('Tổng thanh toán', formatMoney(total), bold: true),
            const SizedBox(height: 22),
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: _submitting || cart.items.isEmpty ? null : _placeOrder,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD66B87),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: _submitting
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        'HOÀN TẤT ĐẶT HÀNG',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Đơn hàng được mô phỏng trong ứng dụng. Chưa gửi đến hệ thống bán hàng thật.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) => Text(
        title,
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
      );

  Widget _field(
    TextEditingController controller,
    String label,
    IconData icon, {
    int maxLines = 1,
    TextInputType keyboard = TextInputType.text,
    bool requiredField = true,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboard,
      validator: validator ??
          (requiredField
              ? (value) => value == null || value.trim().isEmpty
                  ? 'Vui lòng nhập $label'
                  : null
              : null),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFFD66B87)),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _priceRow(String title, String value, {bool bold = false}) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              fontSize: bold ? 16 : 14,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: bold ? const Color(0xFFD66B87) : Colors.black87,
            fontWeight: bold ? FontWeight.bold : FontWeight.w500,
            fontSize: bold ? 17 : 14,
          ),
        ),
      ],
    );
  }

  
Future<void> _placeOrder() async {
  if (!_formKey.currentState!.validate()) return;

  if (widget.cartService.items.isEmpty) return;

  setState(() => _submitting = true);

  await Future<void>.delayed(
    const Duration(milliseconds: 500),
  );

  if (!mounted) return;

  final receiver = _name.text.trim();
  final phone = _phone.text.trim();
  final address = _address.text.trim();
  final payment = _payment;
  final note = _note.text.trim();

  // TẠO ĐƠN HÀNG TRƯỚC KHI XÓA GIỎ
  final order = widget.cartService.createOrder(
    customer: receiver,
    phone: phone,
    address: address,
    payment: payment,
    note: note,
  );

  // XÓA GIỎ HÀNG
  widget.cartService.clearCart();

  setState(() => _submitting = false);

  await showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      return AlertDialog(
        icon: const Icon(
          Icons.check_circle_outline,
          color: Color(0xFFD66B87),
          size: 48,
        ),
        title: const Text('Đặt hàng thành công!'),
        content: Text(
          'Cảm ơn $receiver đã mua hàng tại GlowUp.\n\n'
          'Mã đơn hàng: ${order.id}\n'
          'Tổng thanh toán: ${order.total.toStringAsFixed(0)}đ\n'
          'Địa chỉ: $address\n'
          'Thanh toán: $payment',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
            },
            child: const Text(
              'Hoàn tất',
              style: TextStyle(
                color: Color(0xFFD66B87),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      );
    },
  );

  if (mounted) {
    Navigator.pop(context);
  }
}
}