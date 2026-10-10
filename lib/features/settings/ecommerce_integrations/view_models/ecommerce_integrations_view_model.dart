import 'package:flutter/foundation.dart';
import '../models/ecommerce_models.dart';

class EcommerceIntegrationsViewModel extends ChangeNotifier {
  final List<ConnectedStore> _connectedStores = [];
  final Set<String> _syncingStoreIds = {};

  List<ConnectedStore> get connectedStores =>
      List.unmodifiable(_connectedStores);

  bool isStoreSyncing(String id) => _syncingStoreIds.contains(id);

  int get storesCount => _connectedStores.length;

  void addStore({
    required String name,
    required EcommercePlatform platform,
    required String storeUrl,
    int initialProducts = 124,
  }) {
    final newStore = ConnectedStore(
      id: 'store_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      platform: platform,
      storeUrl: storeUrl,
      productsCount: initialProducts,
      lastSyncedAt: 'Just now',
      isActive: true,
    );
    _connectedStores.add(newStore);
    notifyListeners();
  }

  void disconnectStore(String id) {
    _connectedStores.removeWhere((s) => s.id == id);
    notifyListeners();
  }

  Future<void> syncStore(String id) async {
    _syncingStoreIds.add(id);
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 700));

    final index = _connectedStores.indexWhere((s) => s.id == id);
    if (index != -1) {
      final current = _connectedStores[index];
      _connectedStores[index] = current.copyWith(
        lastSyncedAt: 'Just now',
        productsCount: current.productsCount + 5,
      );
    }
    _syncingStoreIds.remove(id);
    notifyListeners();
  }
}
