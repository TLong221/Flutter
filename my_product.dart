import 'package:flutter/material.dart';
import 'api.dart';
import 'product.dart';

class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyProductState();
}

class _MyProductState extends State<MyProduct> {
  late Future<List<Product>> _futureProducts;

  @override
  void initState() {
    super.initState();
    _futureProducts = testAPI.getAllProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Danh sách sản phẩm"),
      ),
      body: FutureBuilder<List<Product>>(
        future: _futureProducts,
        builder: (context, snapshot) {
          // ⏳ Đang tải
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ❌ Lỗi
          if (snapshot.hasError) {
            return const Center(child: Text("Có lỗi xảy ra"));
          }

          // 📭 Không có dữ liệu
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Không có sản phẩm"));
          }

          // ✅ Có dữ liệu
          final products = snapshot.data!;
          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final p = products[index];
              return _buildItem(p);
            },
          );
        },
      ),
    );
  }

  // ================= ITEM UI =================
  Widget _buildItem(Product p) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: Image.network(
          p.image,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
        ),
        title: Text(
          p.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          "${p.price} \$",
          style: const TextStyle(color: Colors.green),
        ),
      ),
    );
  }
}
