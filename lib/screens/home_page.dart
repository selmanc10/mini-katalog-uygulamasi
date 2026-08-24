import 'package:flutter/material.dart';
import '../models/product.dart';
import '../data/product_data.dart';
import '../widgets/product_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Product> allProducts = [];
  List<Product> displayedProducts = [];
  String selectedCategory = "Tümü";
  
  final List<String> categories = ["Tümü", "Elektronik", "Giyim", "Aksesuar"];

  @override
  void initState() {
    super.initState();
    allProducts = getProducts();
    displayedProducts = allProducts;
  }

  void _searchProduct(String query) {
    setState(() {
      displayedProducts = allProducts.where((p) {
        final matchesName = p.name.toLowerCase().contains(query.toLowerCase());
        final matchesCategory = selectedCategory == "Tümü" || p.category == selectedCategory;
        return matchesName && matchesCategory;
      }).toList();
    });
  }

  void _filterByCategory(String category) {
    setState(() {
      selectedCategory = category;
      if (category == "Tümü") {
        displayedProducts = allProducts;
      } else {
        displayedProducts = allProducts.where((p) => p.category == category).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mini Katalog"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.pushNamed(context, '/cart').then((_) => setState(() {})); 
            },
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Ürün ara...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: _searchProduct,
            ),
          ),
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = category == selectedCategory;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      if (selected) _filterByCategory(category);
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: displayedProducts.length,
              itemBuilder: (context, index) {
                return ProductCard(
                  product: displayedProducts[index],
                  onTap: () {
                    Navigator.pushNamed(
                      context, 
                      '/detail', 
                      arguments: displayedProducts[index]
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}