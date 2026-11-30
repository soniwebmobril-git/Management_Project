import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_test/Models/product_model.dart';
import 'package:provider_test/Providers/cart_provider.dart';
import 'package:provider_test/Screens/cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<ProductModel> products = [
    ProductModel(id: 1, name: 'Shoes', price: 1500),
    ProductModel(id: 2, name: 'Bag', price: 2000),
    ProductModel(id: 3, name: 'Watch', price: 3000),
  ];

  @override
  Widget build(BuildContext context) {
    final cartProvider = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Shopping App'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartScreen()),
              );
            },
            icon: Badge(
              label: Text(cartProvider.cartCount.toString()),
              child: Icon(Icons.shopping_cart),
            ),
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return Card(
            margin: EdgeInsets.all(16),
            child: ListTile(
              title: Text(product.name),
              subtitle: Text('price: ₹${product.price}'),

              trailing: ElevatedButton(
                onPressed: () {
                  context.read<CartProvider>().addToCart(product);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${product.name} add to cart')),
                  );
                },
                child: Text('Add to cart'),
              ),
            ),
          );
        },
      ),
    );
  }
}
