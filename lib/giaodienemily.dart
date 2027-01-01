
import 'package:flutter/material.dart';

class EmilyProfileScreen extends StatelessWidget {
  const EmilyProfileScreen({super.key});

  static const Color blue = Color(0xFF29458F);

  Widget _infoItem(
    IconData icon,
    String title,
    String value,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F3F8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue, size: 27),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF34313A),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF1EFF5),
        foregroundColor: Colors.black87,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Hồ Sơ Hệ Thống',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 21,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 25),
        children: [
          // ẢNH ĐẠI DIỆN VÀ TÊN
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(
              vertical: 28,
              horizontal: 15,
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 65,
                  backgroundColor: const Color(0xFFE5F5F9),
                  child: ClipOval(
                    child: Image.network(
                      'https://cdn-icons-png.flaticon.com/512/4140/4140048.png',
                      width: 125,
                      height: 125,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) {
                        return const Icon(
                          Icons.person,
                          size: 80,
                          color: Colors.teal,
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Emily Johnson',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Sales Manager',
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // THÔNG TIN HỆ THỐNG
          _infoItem(
            Icons.email,
            'Email',
            'emily.johnson@x.dummyjson.com',
          ),

          _infoItem(
            Icons.phone,
            'Số điện thoại',
            '+81 965-431-3024',
          ),

          _infoItem(
            Icons.cake,
            'Ngày sinh',
            '1996-5-30',
          ),

          _infoItem(
            Icons.location_on,
            'Địa chỉ',
            '626 Main Street, Phoenix',
          ),

          _infoItem(
            Icons.work,
            'Công ty',
            'Dooley, Kozey and Cronin',
          ),

          const SizedBox(height: 35),

          // GHI CHÚ HỆ THỐNG
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF42A5F5),
                  Color(0xFF1976D2),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.auto_awesome,
                  color: Colors.white,
                  size: 38,
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Text(
                    'Emily là quản lý hệ thống dữ liệu cho GlowUp này.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
