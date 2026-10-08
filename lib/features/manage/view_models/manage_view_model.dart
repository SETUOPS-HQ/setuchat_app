import 'package:flutter/material.dart';
import '../models/manage_topic_item.dart';

class ManageViewModel extends ChangeNotifier {
  final String storeName = 'Setu Business Hub';
  final String storeStatus = 'Store Live';
  final int totalOrders = 24;
  final int totalProducts = 128;
  final int totalCustomers = 1420;
  final int totalSavedReplies = 18;

  String? _selectedTopicId;
  String? get selectedTopicId => _selectedTopicId;

  late final List<ManageTopicItem> _topics;
  List<ManageTopicItem> get topics => _topics;

  ManageViewModel() {
    _initTopics();
  }

  void _initTopics() {
    _topics = const [
      ManageTopicItem(
        id: 'orders',
        title: 'Orders',
        subtitle:
            'Track customer purchases, fulfillment stages, payment statuses & delivery logs.',
        icon: Icons.receipt_long_rounded,
        accentColor: Color(0xFF1058FF),
        badgeText: '24 Orders',
        tag: 'Sales',
      ),
      ManageTopicItem(
        id: 'products',
        title: 'Products',
        subtitle:
            'Catalog management, stock level alerts, pricing adjustments & variant controls.',
        icon: Icons.inventory_2_rounded,
        accentColor: Color(0xFF00E5A3),
        badgeText: '128 Items',
        tag: 'Inventory',
      ),
      ManageTopicItem(
        id: 'customers',
        title: 'Customers',
        subtitle:
            'Client CRM profiles, buying frequency, segment tags & message timelines.',
        icon: Icons.people_alt_rounded,
        accentColor: Color(0xFF8B5CF6),
        badgeText: '1,420 Clients',
        tag: 'Audience',
      ),
      ManageTopicItem(
        id: 'saved_replies',
        title: 'Save replies',
        subtitle:
            'Pre-written response templates, canned messages & fast shortcuts for quick support.',
        icon: Icons.quickreply_rounded,
        accentColor: Color(0xFFFFA726),
        badgeText: '18 Templates',
        tag: 'Shortcuts',
      ),
    ];
  }

  void selectTopic(String topicId) {
    _selectedTopicId = topicId;
  }
}
