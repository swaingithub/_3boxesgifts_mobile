class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? originalPrice;
  final String imageUrl;
  final double rating;
  final List<String> categories;
  final bool isFeatured;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.imageUrl,
    this.rating = 4.5, // Default rating if not provided
    this.categories = const [],
    this.isFeatured = false,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      name: json['title'] ?? 'Unknown',
      description: json['description'] ?? '',
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      originalPrice: json['compareAtPrice'] != null 
          ? double.tryParse(json['compareAtPrice'].toString()) 
          : null,
      imageUrl: (json['images'] as List).isNotEmpty 
          ? json['images'][0]['originalSrc'] 
          : 'https://via.placeholder.com/400', // Fallback image
      isFeatured: true, // For demo purposes, mark all as featured or add logic
    );
  }
}

