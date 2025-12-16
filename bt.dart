import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Skincare Store',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        // Màu chính là Teal, gần với màu xanh lá cây đậm trong ảnh
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Roboto',
      ),
      home: const ProductGridScreen(),
    );
  }
}

// --- Data Model giả định cho sản phẩm ---
class Product {
  final String name;
  final double price;
  final String imageUrl;
  final double rating;
  final int sold;

  const Product({
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.rating,
    required this.sold,
  });
}

// --- Danh sách sản phẩm giả định ---
const List<Product> dummyProducts = [
  Product(
    name: 'Serum dưỡng ẩm thiên nhiên',
    price: 35.00,
    imageUrl: 'assets/serum.png', // Tên ảnh mẫu
    rating: 4.5,
    sold: 520,
  ),
  Product(
    name: 'Kem dưỡng ẩm làm sáng da',
    price: 42.50,
    imageUrl: 'assets/cream.png',
    rating: 4.9,
    sold: 315,
  ),
  Product(
    name: 'Nước hoàn cân bằng da',
    price: 28.99,
    imageUrl: 'assets/toner.png',
    rating: 4.2,
    sold: 580,
  ),
  Product(
    name: 'Mặt nạ trẻ hóa da (5 gói)',
    price: 19.99,
    imageUrl: 'assets/mask.png',
    rating: 4.7,
    sold: 680,
  ),
];


class ProductGridScreen extends StatelessWidget {
  const ProductGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Kích hoạt Snackbar thông báo mua hàng khi màn hình được build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showSuccessSnackbar(context);
    });

    return Scaffold(
      // 1. Thanh tìm kiếm (AppBar)
      appBar: AppBar(
        automaticallyImplyLeading: false, // Ẩn nút back
        toolbarHeight: 70,
        backgroundColor: Colors.white,
        elevation: 0,
        title: _buildSearchBar(context),
      ),

      // 2. Nội dung chính (GridView)
      body: GridView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: dummyProducts.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 sản phẩm mỗi hàng
          childAspectRatio: 0.7, // Tỷ lệ chiều rộng/chiều cao của mỗi item
          crossAxisSpacing: 8.0,
          mainAxisSpacing: 8.0,
        ),
        itemBuilder: (context, index) {
          return ProductCard(product: dummyProducts[index]);
        },
      ),

      // 3. Thanh điều hướng dưới cùng
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  // --- Widget Thanh tìm kiếm tùy chỉnh ---
  Widget _buildSearchBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(25.0),
        border: Border.all(color: Colors.grey.shade300)
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 8),
          const Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Tìm kiếm...',
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.shopping_cart, color: Colors.orange.shade700),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.chat_bubble_outline, color: Colors.orange.shade700),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  // --- Widget Thanh điều hướng dưới cùng ---
  Widget _buildBottomNavBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.deepOrange, // Màu cam như ảnh mẫu
      unselectedItemColor: Colors.grey.shade600,
      backgroundColor: Colors.white,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Trang chủ',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.store),
          label: 'Chính hãng',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.notifications),
          label: 'Thông báo',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Tôi',
        ),
      ],
    );
  }

  // --- Hiển thị thông báo (Snackbar) ---
  void _showSuccessSnackbar(BuildContext context) {
    // Màu nền xanh lá cây đậm
    final Color successColor = Colors.teal.shade700; 

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text(
          'Đã mua sản phẩm!', // Thông báo từ ảnh 3
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        backgroundColor: successColor,
        duration: const Duration(seconds: 4),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.0)),
        margin: const EdgeInsets.only(bottom: 55.0, left: 10.0, right: 10.0),
      ),
    );
  }
}

// --- Widget Card sản phẩm ---
class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    final Color accentColor = Colors.teal.shade700; // Màu xanh lá cho nút

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Khu vực hình ảnh
          Expanded(
            child: Stack(
              children: [
                Center(
                  child: Image.asset(
                    product.imageUrl,
                    fit: BoxFit.cover,
                  ),
                ),
                // Có thể thêm trang trí chanh và lá bạc hà tại đây nếu dùng ảnh nền.
              ],
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w500, height: 1.2),
                ),
                const SizedBox(height: 4),
                // Giá
                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: TextStyle(
                      color: Colors.deepOrange, // Màu cam/đỏ cho giá
                      fontWeight: FontWeight.bold,
                      fontSize: 16),
                ),
                const SizedBox(height: 4),
                // Đánh giá và số lượng đã bán
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 14),
                    Text(
                      ' ${product.rating} | Đã bán ${product.sold}',
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),

          // Nút bấm
          Row(
            children: [
              // Nút Thêm vào giỏ hàng (Icon)
              Expanded(
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    border: Border.all(color: accentColor),
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(8.0),
                    ),
                  ),
                  child: Icon(Icons.shopping_cart_outlined, color: accentColor),
                ),
              ),

              // Nút Mua ngay (Text)
              Expanded(
                child: InkWell(
                  onTap: () {},
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: accentColor,
                      borderRadius: const BorderRadius.only(
                        bottomRight: Radius.circular(8.0),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'Mua ngay',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}