
import 'package:flutter/material.dart';
import 'models/product.dart';

class ApiService {
  static final List<Product> products = [
    // 1. SON KEM
    Product(
      id: 1,
      name: 'Son Kem Velvet Matte',
      brand: 'MAYBELLINE',
      category: 'Môi',
      imageUrl:
          'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=900',
      images: [
        'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=900',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQdtiqxqoZ4AR274bHTHfdR6vpgvKiTjsqTujxLta2fwA&s=10',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ94x-3BZfaEonP5bUeDcgG-_attgnqQIInTiMo7VNZLQ&s=10',
      ],
      price: 259000,
      rating: 4.9,
      description: 'Son kem lì mềm mịn, lên màu chuẩn và lâu trôi.',
      volume: '3.5g',
      finish: 'Lì',
      skinType: 'Mọi loại da',
      shades: ['Đỏ đất', 'Hồng đào', 'Cam cháy', 'Đỏ rượu'],
      shadeColors: [
        0xFF9C343C,
        0xFFE78A9B,
        0xFFD66A3C,
        0xFF641D36,
      ],
    ),

    // 2. KEM NỀN
    Product(
      id: 2,
      name: 'Kem Nền Fit Me',
      brand: 'MAYBELLINE',
      category: 'Mặt',
      imageUrl:
        'https://media.ulta.com/i/ulta/2282913?fmt=auto&h=1080&w=1080',
      images: [
        'https://media.ulta.com/i/ulta/2282913?fmt=auto&h=1080&w=1080',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQUFKjaK_NJuzizjh1mjPgx6-0q2yETNr9YZb4S99sf7w&s=10',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSVFemJrENMcMnouGUnSRUdnPE_QxXS7qUUl4pJE_WtLA&s=10',
      ],
      price: 329000,
      rating: 4.8,
      description: 'Kem nền mỏng nhẹ, hỗ trợ che phủ và kiềm dầu.',
      volume: '30ml',
      finish: 'Tự nhiên',
      skinType: 'Da dầu',
      shades: ['Ivory', 'Natural', 'Beige', 'Honey'],
      shadeColors: [
        0xFFF3D2B5,
        0xFFE5B88E,
        0xFFC98D65,
        0xFFAA704D,
      ],
    ),

    // 3. BẢNG PHẤN MẮT
    Product(
      id: 3,
      name: 'Bảng Phấn Mắt Nude',
      brand: 'ROMAND',
      category: 'Mắt',
      imageUrl:
          'https://images.unsplash.com/photo-1512496015851-a90fb38ba796?w=900',
      images: [
        'https://images.unsplash.com/photo-1512496015851-a90fb38ba796?w=900',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQe5V9jC8UCLLN71vMMCHB5mEAMheBrn_pbNVgD_mMwUA&s=10',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7EmVBe4ebs8aB6mTc2uKgKE5aA60nepYeutPzxZeyiA&s=10',
      ],
      price: 389000,
      rating: 4.9,
      description: 'Bảng màu mắt nude với các màu lì và nhũ.',
      volume: '10 màu',
      finish: 'Lì và nhũ',
      skinType: 'Mọi loại da',
      shades: ['Nude', 'Rose', 'Brown'],
      shadeColors: [
        0xFFD6B49C,
        0xFFD78C9D,
        0xFF91654D,
      ],
    ),

    // 4. PHẤN MÁ HỒNG
    Product(
      id: 4,
      name: 'Phấn Má Hồng Blush',
      brand: '3CE',
      category: 'Mặt',
      imageUrl:
          'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=900',
      images: [
        'https://images.unsplash.com/photo-1596462502278-27bfdc403348?w=900',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQcBYKc5JjCD4OrC-F4wNvKajcDtKahlZm8AwD7gce_Ng&s=10',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRXpK9QDrzZD8XcgAwneD-O2OS1DIc0r6CumwzoLla2_w&s=10',
      ],
      price: 299000,
      rating: 4.7,
      description: 'Phấn má hồng mịn nhẹ, tạo hiệu ứng ửng hồng tự nhiên.',
      volume: '5g',
      finish: 'Mịn lì',
      skinType: 'Mọi loại da',
      shades: ['Baby Pink', 'Peach', 'Coral'],
      shadeColors: [
        0xFFF1A1B0,
        0xFFF3B28D,
        0xFFE98269,
      ],
    ),

    // 5. MASCARA
    Product(
      id: 5,
      name: 'Mascara Volume Express',
      brand: 'MAYBELLINE',
      category: 'Mắt',
      imageUrl:
          'https://images.unsplash.com/photo-1706170498499-235824fd317c?w=900',
      images: [
        'https://images.unsplash.com/photo-1706170498499-235824fd317c?w=900',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS63brjxvIKhxB_D01rqH-x5c5zN7biZKHlHDaFD4kykw&s=10',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRViAr_-RCIs45z_92oJriRKJ84i1f341spwic8Q3C_hw&s=10',
      ],
      price: 219000,
      rating: 4.6,
      description: 'Mascara giúp mi trông dày và cong hơn.',
      volume: '9ml',
      finish: 'Tự nhiên',
      skinType: 'Mọi loại da',
      shades: ['Black', 'Brown'],
      shadeColors: [
        0xFF252525,
        0xFF754A34,
      ],
    ),

    // 6. BỘ CỌ TRANG ĐIỂM
    Product(
      id: 6,
      name: 'Cọ Trang Điểm Professional',
      brand: 'MINISO',
      category: 'Dụng cụ',
      imageUrl:
          'https://images.unsplash.com/photo-1678695692040-e9a39502c357?w=900',
      images: [
        'https://images.unsplash.com/photo-1678695692040-e9a39502c357?w=900',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQlZqAt39Gv87uWq465v6zqeQkn3N3NrbYYULU6xRPuVg&s=10',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTJ3lG1IKJYbBXmJZKkezSeTtgSEwFfvriV8K03_6dp2w&s=10',
      ],
      price: 159000,
      rating: 4.5,
      description: 'Bộ cọ trang điểm mềm mại, tiện lợi khi sử dụng.',
      volume: 'Bộ 5 cọ',
      finish: 'Mềm mại',
      skinType: 'Mọi loại da',
      shades: ['Rose Gold', 'Pink'],
      shadeColors: [
        0xFFC9879A,
        0xFFE8AAB8,
      ],
    ),

    // 7. SON DƯỠNG
    Product(
      id: 7,
      name: 'Son Dưỡng Môi Lip Balm',
      brand: 'LANEIGE',
      category: 'Môi',
      imageUrl:
          'https://uk.glossier.com/cdn/shop/files/glossier-bdc-wildfig-carousel-3_43e754ac-a995-4d7a-8c7c-e0e4f9724600.png?v=1744988608',
      images: [
        'https://uk.glossier.com/cdn/shop/files/glossier-bdc-wildfig-carousel-3_43e754ac-a995-4d7a-8c7c-e0e4f9724600.png?v=1744988608',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_f9mFBFKAVMUmzZs0Lu80t4on6kW9GAlXZ-iL25Uyxw&s=10',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSvYC83LOwJkOpKcrOV4BwDmmg_CwY1N9GFn8YvnQR-6g&s=10',
      ],
      price: 199000,
      rating: 4.8,
      description: 'Son dưỡng giúp môi mềm mại và bổ sung độ ẩm.',
      volume: '10g',
      finish: 'Bóng nhẹ',
      skinType: 'Mọi loại da',
      shades: ['Berry', 'Peach', 'Clear'],
      shadeColors: [
        0xFF9E435E,
        0xFFE7A18D,
        0xFFF4D8D4,
      ],
    ),

    // 8. PHẤN PHỦ INNISFREE
    Product(
      id: 8,
      name: 'Phấn Phủ Kiềm Dầu',
      brand: 'INNISFREE',
      category: 'Mặt',
      imageUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS1dxkpQ7rxJecQ4sryp30mWd_N3rqsi28MDW99YaZE7w&s=10',
      images: [
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS1dxkpQ7rxJecQ4sryp30mWd_N3rqsi28MDW99YaZE7w&s=10',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTJAtlIEyHTRklwmVif1pMySyETvyLIXlX_s-1flAzELg&s=10',
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRiMZVRvSYhFRmuRbg35NLtMfmlGqqy9udAOZEVPhiisA&s=10',
      ],
      price: 189000,
      rating: 4.7,
      description: 'Phấn phủ giúp lớp trang điểm khô thoáng, hạn chế bóng dầu.',
      volume: '5g',
      finish: 'Lì',
      skinType: 'Da dầu',
      shades: ['Translucent', 'Natural'],
      shadeColors: [
        0xFFE8D8C6,
        0xFFD3AE8E,
      ],
    ),
  ];

  // Lấy toàn bộ sản phẩm
  static Future<List<Product>> getProducts() async {
    await Future<void>.delayed(
      const Duration(milliseconds: 250),
    );
    return products;
  }

  // Lấy sản phẩm theo ID
  static Future<Product?> getProductById(int id) async {
    for (final product in products) {
      if (product.id == id) {
        return product;
      }
    }
    return null;
  }

  // Lọc sản phẩm theo danh mục
  static Future<List<Product>> getProductsByCategory(
    String category,
  ) async {
    if (category == 'Tất cả') {
      return products;
    }

    return products
        .where((product) => product.category == category)
        .toList();
  }
}

Color productShadeColor(int value) {
  return Color(value);
}
