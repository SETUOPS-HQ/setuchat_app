enum EcommercePlatform {
  shopify,
  woocommerce,
  daraz,
  customApi,
}

class ConnectedStore {
  final String id;
  final String name;
  final EcommercePlatform platform;
  final String storeUrl;
  final int productsCount;
  final String lastSyncedAt;
  final bool isActive;

  const ConnectedStore({
    required this.id,
    required this.name,
    required this.platform,
    required this.storeUrl,
    this.productsCount = 0,
    required this.lastSyncedAt,
    this.isActive = true,
  });

  ConnectedStore copyWith({
    String? id,
    String? name,
    EcommercePlatform? platform,
    String? storeUrl,
    int? productsCount,
    String? lastSyncedAt,
    bool? isActive,
  }) {
    return ConnectedStore(
      id: id ?? this.id,
      name: name ?? this.name,
      platform: platform ?? this.platform,
      storeUrl: storeUrl ?? this.storeUrl,
      productsCount: productsCount ?? this.productsCount,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      isActive: isActive ?? this.isActive,
    );
  }
}
