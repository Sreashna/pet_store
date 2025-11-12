class Product {
  final int id;
  final String name;
  final String image;
  final double price;
  final double rating;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.rating,
    required this.description,
  });

  factory Product.fromJson(Map<String, dynamic> j) => Product(
    id: j['id'],
    name: j['name'],
    image: j['image'],
    price: (j['price'] is int) ? (j['price'] as int).toDouble() : (j['price'] as num).toDouble(),
    rating: (j['rating'] is int) ? (j['rating'] as int).toDouble() : (j['rating'] as num).toDouble(),
    description: j['description'] ?? '',
  );
}

