class Product {
  final int id;
  final String name;
  final double price;
  final String image;
  final String description;
  final String category;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
    required this.category,
  });

  factory Product.fromJson(
    Map<String, dynamic> json, {
    String? fallbackCategory,
  }) {
    return Product(
      id: json["id"],
      name: json["title"] ?? json["name"] ?? "",
      price: (json["price"] as num).toDouble(),
      image: json["thumbnail"] ?? json["image"] ?? "",
      description: json["description"] ?? "",
      category: json["category_ar"] ?? fallbackCategory ?? "عطور نسائية",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": name,
      "price": price,
      "thumbnail": image,
      "description": description,
      "category_ar": category,
    };
  }
}