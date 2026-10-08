enum ProductStockStatus {
  inStock('In Stock'),
  lowStock('Low Stock (≤5)'),
  outOfStock('Out of Stock');

  final String label;
  const ProductStockStatus(this.label);
}

enum ProductPublishStatus {
  active('Active'),
  paused('Paused'),
  draft('Draft');

  final String label;
  const ProductPublishStatus(this.label);
}

class ProductModel {
  final String id;
  final String title;
  final String sku;
  final String category;
  final String? duration;
  final double price;
  final String currency;
  final int stockCount;
  final ProductStockStatus stockStatus;
  final ProductPublishStatus publishStatus;
  final String? imageUrl;
  final String? description;
  final String? productUrl;
  final List<String> images;
  final List<Map<String, dynamic>> stockLocations;
  final DateTime createdAt;

  const ProductModel({
    required this.id,
    required this.title,
    required this.sku,
    required this.category,
    this.duration,
    required this.price,
    this.currency = 'BDT (৳)',
    required this.stockCount,
    required this.stockStatus,
    required this.publishStatus,
    this.imageUrl,
    this.description,
    this.productUrl,
    this.images = const [],
    this.stockLocations = const [],
    required this.createdAt,
  });

  ProductModel copyWith({
    String? id,
    String? title,
    String? sku,
    String? category,
    String? duration,
    double? price,
    String? currency,
    int? stockCount,
    ProductStockStatus? stockStatus,
    ProductPublishStatus? publishStatus,
    String? imageUrl,
    String? description,
    String? productUrl,
    List<String>? images,
    List<Map<String, dynamic>>? stockLocations,
    DateTime? createdAt,
  }) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      sku: sku ?? this.sku,
      category: category ?? this.category,
      duration: duration ?? this.duration,
      price: price ?? this.price,
      currency: currency ?? this.currency,
      stockCount: stockCount ?? this.stockCount,
      stockStatus: stockStatus ?? this.stockStatus,
      publishStatus: publishStatus ?? this.publishStatus,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      productUrl: productUrl ?? this.productUrl,
      images: images ?? this.images,
      stockLocations: stockLocations ?? this.stockLocations,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
