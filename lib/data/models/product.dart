class Category {
  final String id;
  final String name;
  final String slug;

  Category({
    required this.id,
    required this.name,
    required this.slug,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
    );
  }
}

class Product {
  final String id;
  final String name;
  final String slug;
  final String description;
  final double price;
  final int stock;
  final String? imageUrl;
  final Category? category;
  final double? averageRating;
  final int? totalReviews;

  Product({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.price,
    required this.stock,
    this.imageUrl,
    this.category,
    this.averageRating,
    this.totalReviews,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      stock: json['stock'] ?? 0,
      imageUrl: json['image_url'],
      category: json['categories'] != null ? Category.fromJson(json['categories']) : null,
      averageRating: json['average_rating'] != null ? (json['average_rating']).toDouble() : null,
      totalReviews: json['total_reviews'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'price': price,
      'stock': stock,
      'image_url': imageUrl,
    };
  }
}
