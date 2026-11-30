import 'package:flutter/cupertino.dart';
import 'package:provider_test/Models/product_model.dart';

class CartProvider extends ChangeNotifier {
  //change notifier isliye use krte hai class ka data chng hone par apne listeners ko notify krta hai

  //-----Card ki list----
  List<ProductModel> cartItems = [];

  //------Product ko add karna----
  void addToCart(ProductModel product) {
    cartItems.add(product);
    notifyListeners();
  }

  //-----Product ko remove karna-----
  void removeFromCart(int id) {
    cartItems.removeWhere((product) => product.id == id);
    notifyListeners();
  }

  //---Total price calculate karne ke liye ----
  double get totalPrice {
    return cartItems.fold(
      0.0,
      (total, product) => total + (product.price * product.quantity),
    );
  }

  //---Total products ki count ---------
  int get cartCount {
    return cartItems.length;
  }

  //----Card empty karna---------
  void clearCart() {
    cartItems.clear();
    notifyListeners();
  }
}
