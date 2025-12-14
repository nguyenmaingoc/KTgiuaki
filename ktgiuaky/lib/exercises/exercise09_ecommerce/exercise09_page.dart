import 'package:flutter/material.dart';
import 'api.dart';
import 'product.dart';

class Exercise09Page extends StatefulWidget {
  const Exercise09Page({super.key});

  @override
  State<Exercise09Page> createState() => _Exercise09PageState();
}

class _Exercise09PageState extends State<Exercise09Page> {
  List<Product> products = [];
  List<Product> filtered = [];
  List<Product> cart = [];

  bool loading = true;
  String keyword = "";

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    products = await testAPI.getAllProduct();
    filtered = products;
    setState(() => loading = false);
  }

  void search(String text) {
    setState(() {
      keyword = text;
      filtered = products
          .where((p) =>
              p.title.toLowerCase().contains(text.toLowerCase()))
          .toList();
    });
  }

  void addToCart(Product p) {
    setState(() {
      cart.add(p);
    });
  }

  void removeFromCart(Product p) {
    setState(() {
      cart.remove(p);
    });
  }

  void openCart() {
    showModalBottomSheet(
      context: context,
      builder: (_) => Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              "🛒 Giỏ hàng",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: cart.isEmpty
                ? const Center(child: Text("Chưa có sản phẩm"))
                : ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (_, i) {
                      final p = cart[i];
                      return ListTile(
                        leading: Image.network(
                          p.image,
                          width: 40,
                          height: 40,
                          fit: BoxFit.contain,
                        ),
                        title: Text(
                          p.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => removeFromCart(p),
                        ),
                      );
                    },
                  ),
          )
        ],
      ),
    );
  }

  int get crossAxisCount {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 4;
    if (width > 800) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        backgroundColor: Colors.tealAccent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Bài tập 9- Danh sách sản phẩm",
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart, color: Colors.black),
                onPressed: openCart,
              ),
              if (cart.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      cart.length.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
            ],
          )
        ],
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // SEARCH
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: TextField(
                    onChanged: search,
                    decoration: InputDecoration(
                      hintText: "Tìm kiếm sản phẩm...",
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                // PRODUCT GRID
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: filtered.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      childAspectRatio: 0.7,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemBuilder: (_, index) {
                      final p = filtered[index];

                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            )
                          ],
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Image.network(
                                  p.image,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                p.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(6),
                              child: Text(
                                "\$${p.price}",
                                style: const TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            ElevatedButton(
                              onPressed: () => addToCart(p),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                minimumSize: const Size(double.infinity, 36),
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    bottom: Radius.circular(16),
                                  ),
                                ),
                              ),
                              child: const Text("Thêm vào giỏ"),
                            )
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
