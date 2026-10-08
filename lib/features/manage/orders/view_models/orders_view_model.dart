import 'package:flutter/material.dart';
import '../models/order_model.dart';

class OrdersViewModel extends ChangeNotifier {
  final List<OrderModel> _orders = [];
  String _selectedFilter = 'All Orders';
  String _searchQuery = '';

  List<OrderModel> get allOrders => List.unmodifiable(_orders);
  String get selectedFilter => _selectedFilter;
  String get searchQuery => _searchQuery;

  final List<String> filterTabs = const [
    'All Orders',
    'Pending',
    'Confirmed',
    'Shipped',
    'Delivered',
    'Cancelled',
  ];

  OrdersViewModel() {
    _initDemoOrders();
  }

  void _initDemoOrders() {
    _orders.addAll([
      OrderModel(
        id: 'ord-1001',
        orderCode: '#1001-259B',
        orderType: 'BOOKING',
        customerName: 'Faiaz Hasan',
        phone: '01521759545',
        items: 'Agri Research paper',
        totalAmount: 8000.0,
        status: OrderStatus.delivered,
        courierSlot: '2026-09-28 · 10:00 AM - 11:00 AM',
        date: '28 Sept 2026',
        isSelected: false,
      ),
    ]);
  }

  // Filtered orders getter
  List<OrderModel> get filteredOrders {
    return _orders.where((order) {
      // 1. Tab status filter
      if (_selectedFilter != 'All Orders') {
        if (order.status.label.toLowerCase() != _selectedFilter.toLowerCase()) {
          return false;
        }
      }

      // 2. Search query filter
      if (_searchQuery.trim().isNotEmpty) {
        final query = _searchQuery.toLowerCase().trim();
        final matchesCode = order.orderCode.toLowerCase().contains(query);
        final matchesName = order.customerName.toLowerCase().contains(query);
        final matchesPhone = order.phone.contains(query);
        final matchesItems = order.items.toLowerCase().contains(query);

        if (!matchesCode && !matchesName && !matchesPhone && !matchesItems) {
          return false;
        }
      }

      return true;
    }).toList();
  }

  // Metrics
  int get pendingCount =>
      _orders.where((o) => o.status == OrderStatus.pending).length;
  int get confirmedCount =>
      _orders.where((o) => o.status == OrderStatus.confirmed).length;
  int get shippedCount =>
      _orders.where((o) => o.status == OrderStatus.shipped).length;
  int get deliveredCount =>
      _orders.where((o) => o.status == OrderStatus.delivered).length;
  int get cancelledCount =>
      _orders.where((o) => o.status == OrderStatus.cancelled).length;

  double get totalRevenue => _orders.fold<double>(
        0.0,
        (sum, order) => sum + order.totalAmount,
      );

  // Selection
  int get selectedCount => _orders.where((o) => o.isSelected).length;
  bool get isAllSelected =>
      _orders.isNotEmpty && _orders.every((o) => o.isSelected);

  void toggleSelectAll(bool select) {
    for (final order in _orders) {
      order.isSelected = select;
    }
    notifyListeners();
  }

  void toggleOrderSelection(String orderId) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index].isSelected = !_orders[index].isSelected;
      notifyListeners();
    }
  }

  void clearSelection() {
    for (final order in _orders) {
      order.isSelected = false;
    }
    notifyListeners();
  }

  // Filters & Search
  void setFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Order Mutations
  void updateOrderStatus(String orderId, OrderStatus newStatus) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index != -1) {
      _orders[index].status = newStatus;
      notifyListeners();
    }
  }

  void deleteOrder(String orderId) {
    _orders.removeWhere((o) => o.id == orderId);
    notifyListeners();
  }

  void deleteSelectedOrders() {
    _orders.removeWhere((o) => o.isSelected);
    notifyListeners();
  }
}
