
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_test/Providers/cart_provider.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Cart Screen'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<CartProvider>().clearCart();
            },
            icon: Icon(Icons.delete),
          ),
        ],
      ),

      body: Consumer<CartProvider>(
        builder: (context, provider, child) {

          if (provider.cartItems.isEmpty) {
            return Center(
              child: Text('Cart is Empty'),
            );
          }

          return Column(
            children: [

              Expanded(
                child: ListView.builder(
                  itemCount: provider.cartItems.length,
                  itemBuilder: (context, index) {

                    final product = provider.cartItems[index];

                    final subtotal =
                        product.price * product.quantity;

                    return Card(
                      margin: EdgeInsets.all(10),

                      child: ListTile(

                        title: Text(
                          product.name,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Price: ₹ ${product.price}'),
                            Text('Quantity: ${product.quantity}'),
                          ],
                        ),

                        trailing: Text(
                          '₹ $subtotal',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        leading: IconButton(
                          onPressed: () {
                            provider.removeFromCart(index);
                          },
                          icon: Icon(
                            Icons.remove_circle,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              Padding(
                padding: EdgeInsets.only(bottom: 60,left: 20,right: 20),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Text(
                      'Total Amount',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      '₹ ${provider.totalPrice.toString()}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
