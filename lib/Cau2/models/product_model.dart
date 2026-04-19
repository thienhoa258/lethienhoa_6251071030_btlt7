class ProductModel {
  final String title;
  final double price;
  final String description;

  ProductModel({required this.title, required this.price, required this.description});

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      title: json['title'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      description: json['description'] ?? '',
    );
  }
}