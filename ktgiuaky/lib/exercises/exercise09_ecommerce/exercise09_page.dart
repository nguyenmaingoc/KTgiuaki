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
  Map<Product, int> cart = {};

  bool loading = true;
  String keyword = "";
  String selectedCategory = "Tất cả";
  String selectedPrice = "Tất cả";

  final List<String> priceOptions = [
    "Tất cả",
    "< 50\$",
    "50\$ – 100\$",
    "≥ 100\$",
  ];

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

  // ---------- FILTER ----------
  void applyFilter() {
    setState(() {
      filtered = products.where((p) {
        final matchName =
            p.title.toLowerCase().contains(keyword.toLowerCase());

        final matchCategory =
            selectedCategory == "Tất cả" ||
                p.category == selectedCategory;

        bool matchPrice = true;
        if (selectedPrice == "< 50\$") {
          matchPrice = p.price < 50;
        } else if (selectedPrice == "50\$ – 100\$") {
          matchPrice = p.price >= 50 && p.price <= 100;
        } else if (selectedPrice == "≥ 100\$") {
          matchPrice = p.price >= 100;
        }

        return matchName && matchCategory && matchPrice;
      }).toList();
    });
  }

  void search(String text) {
    keyword = text;
    applyFilter();
  }

  // ---------- CART ----------
  void addToCart(Product p) {
    setState(() {
      cart[p] = (cart[p] ?? 0) + 1;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Đã thêm '${p.title}' vào giỏ hàng")),
    );
  }

  void removeProduct(Product p) {
    setState(() {
      cart.remove(p);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Đã xóa '${p.title}'")),
    );
  }

  double get totalPrice {
    double total = 0;
    cart.forEach((p, qty) {
      total += p.price * qty;
    });
    return total;
  }

  void openCart() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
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
                : ListView(
                    children: cart.entries.map((entry) {
                      final p = entry.key;
                      final qty = entry.value;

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
                        subtitle: Text("\$${p.price}"),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: () {
                                setState(() {
                                  if (qty > 1) {
                                    cart[p] = qty - 1;
                                  } else {
                                    removeProduct(p);
                                  }
                                });
                              },
                            ),
                            Text(qty.toString()),
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () {
                                setState(() {
                                  cart[p] = qty + 1;
                                });
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete,
                                  color: Colors.red),
                              onPressed: () => removeProduct(p),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  "Tổng tiền: \$${totalPrice.toStringAsFixed(2)}",
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Thanh toán thành công")),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    minimumSize: const Size(double.infinity, 40),
                  ),
                  child: const Text(
                    "Thanh toán",
                    style: TextStyle(color: Colors.white),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  int get crossAxisCount {
    final w = MediaQuery.of(context).size.width;
    if (w > 1200) return 4;
    if (w > 800) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.tealAccent,
        centerTitle: true,
        title: const Text(
          "Bài tập 9 - Danh sách sản phẩm",
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon:
                    const Icon(Icons.shopping_cart, color: Colors.white),
                onPressed: openCart,
              ),
              if (cart.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: Colors.red,
                    child: Text(
                      cart.values
                          .fold(0, (a, b) => a + b)
                          .toString(),
                      style: const TextStyle(
                          fontSize: 10, color: Colors.white),
                    ),
                  ),
                )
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
                    decoration: const InputDecoration(
                      hintText: "Tìm kiếm sản phẩm...",
                      prefixIcon: Icon(Icons.search),
                      filled: true,
                    ),
                  ),
                ),

                // FILTER ROW
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    children: [
                      // CATEGORY
                      Expanded(
                        child: DropdownButton<String>(
                          value: selectedCategory,
                          isExpanded: true,
                          items: [
                            "Tất cả",
                            ...products.map((e) => e.category).toSet()
                          ]
                              .map((c) =>
                                  DropdownMenuItem(
                                      value: c, child: Text(c)))
                              .toList(),
                          onChanged: (v) {
                            selectedCategory = v!;
                            applyFilter();
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      // PRICE
                      Expanded(
                        child: DropdownButton<String>(
                          value: selectedPrice,
                          isExpanded: true,
                          items: priceOptions
                              .map((p) => DropdownMenuItem(
                                    value: p,
                                    child: Text(p),
                                  ))
                              .toList(),
                          onChanged: (v) {
                            selectedPrice = v!;
                            applyFilter();
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                // GRID
                Expanded(
  child: filtered.isEmpty
      ? const Center(
          child: Text(
            "Sản phẩm này không tồn tại",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.grey,
            ),
          ),
        )
      : GridView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: filtered.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 0.72,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (_, i) {
            final p = filtered[i];

            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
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
                    ),
                  ),
                  Text(
                    "\$${p.price}",
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => addToCart(p),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      minimumSize: const Size(double.infinity, 36),
                    ),
                    child: const Text(
                      "Thêm vào giỏ",
                      style: TextStyle(color: Colors.white),
                    ),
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
