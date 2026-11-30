class ProductModel {
  final int id;
  final String name;
  final double price;
  final int quantity;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    this.quantity = 1,});


}
