import 'package:flutter/material.dart';
import '../models/customer_model.dart';

class CustomersViewModel extends ChangeNotifier {
  final List<CustomerModel> _customers = [];
  String _searchQuery = '';
  String _selectedSource = 'All Sources';
  String _selectedVipTier = 'All Tiers';

  List<CustomerModel> get allCustomers => List.unmodifiable(_customers);
  String get searchQuery => _searchQuery;
  String get selectedSource => _selectedSource;
  String get selectedVipTier => _selectedVipTier;

  final List<String> sourceOptions = const [
    'All Sources',
    'Web Widget',
    'WhatsApp',
    'Facebook',
    'Instagram',
  ];

  final List<String> vipTierOptions = const [
    'All Tiers',
    'Platinum',
    'Gold',
    'Silver',
    'Standard',
  ];

  CustomersViewModel() {
    _initDefaultCustomers();
  }

  void _initDefaultCustomers() {
    _customers.addAll([
      CustomerModel(
        id: 'cust_101',
        name: 'Faiaz Hasan',
        identifier: '39124231470523686',
        avatarUrl: null,
        channel: CustomerChannel.facebook,
        vipTier: VipTier.platinum,
        conversationCount: 1,
        lastActive: 'Oct 01',
        tags: const ['service_inquiry', 'product_availability', 'clarification'],
        email: 'faiaz.hasan@example.com',
        phone: '+880 1521-759545',
        notes: 'High-value client interested in agriculture advisory research.',
        location: 'Mirpur 1, Dhaka',
        totalOrders: 1,
        lifetimeValue: '৳8,000',
        socialSearchQuery: 'Faiaz Hasan',
        conversations: const [
          CustomerConversationThread(
            id: '#7d582042',
            channel: CustomerChannel.facebook,
            timeAgo: '6d ago',
            status: 'Resolved',
            isAiAutopilot: true,
            lastMessage: 'Just a moment, getting a human for you...',
            previewMessages: [
              CustomerMessagePreview(
                sender: 'Faiaz Hasan',
                text: 'Hi, do you have research advisory available for organic agro-fertilizer?',
                time: '6d ago • 10:14 AM',
                isCustomer: true,
              ),
              CustomerMessagePreview(
                sender: 'AI Autopilot',
                text: 'Hello Faiaz! Yes, we offer consulting packages for sustainable fertilizer formulation.',
                time: '6d ago • 10:15 AM',
                isCustomer: false,
              ),
              CustomerMessagePreview(
                sender: 'Faiaz Hasan',
                text: 'Can I speak with a representative to finalize the order?',
                time: '6d ago • 10:18 AM',
                isCustomer: true,
              ),
              CustomerMessagePreview(
                sender: 'AI Autopilot',
                text: 'Just a moment, getting a human for you...',
                time: '6d ago • 10:18 AM',
                isCustomer: false,
              ),
            ],
          ),
        ],
        createdAt: DateTime(2026, 10, 1),
      ),
      CustomerModel(
        id: 'cust_102',
        name: 'Customer (Test)',
        identifier: 'sim_1790525909975',
        avatarUrl: null,
        channel: CustomerChannel.webChat,
        vipTier: VipTier.standard,
        conversationCount: 1,
        lastActive: 'Sep 27',
        tags: const ['test_run', 'new_lead'],
        email: 'test.customer1@setuchat.app',
        phone: '+880 1711-000001',
        notes: 'Automated test visitor from web widget.',
        location: 'Gulshan 2, Dhaka',
        totalOrders: 0,
        lifetimeValue: '৳0',
        socialSearchQuery: 'Customer (Test)',
        conversations: const [
          CustomerConversationThread(
            id: '#9a410311',
            channel: CustomerChannel.webChat,
            timeAgo: '11d ago',
            status: 'Active',
            isAiAutopilot: false,
            lastMessage: 'Hi, checking catalog prices for bulk orders.',
            previewMessages: [
              CustomerMessagePreview(
                sender: 'Customer',
                text: 'Hi, checking catalog prices for bulk orders.',
                time: '11d ago • 04:30 PM',
                isCustomer: true,
              ),
            ],
          ),
        ],
        createdAt: DateTime(2026, 9, 27),
      ),
      CustomerModel(
        id: 'cust_103',
        name: 'Customer (Test)',
        identifier: 'sim_1790453862175',
        avatarUrl: null,
        channel: CustomerChannel.webChat,
        vipTier: VipTier.platinum,
        conversationCount: 1,
        lastActive: 'Sep 27',
        tags: const ['vip_member'],
        email: 'test.customer2@setuchat.app',
        phone: '+880 1711-000002',
        notes: 'Returning web visitor with priority platinum perks.',
        location: 'Banani, Dhaka',
        totalOrders: 2,
        lifetimeValue: '৳14,500',
        socialSearchQuery: 'Customer (Test)',
        conversations: const [
          CustomerConversationThread(
            id: '#8e331904',
            channel: CustomerChannel.webChat,
            timeAgo: '11d ago',
            status: 'Resolved',
            isAiAutopilot: true,
            lastMessage: 'Your advisory report has been sent to your email.',
            previewMessages: [
              CustomerMessagePreview(
                sender: 'Customer',
                text: 'When will I receive my consultation schedule?',
                time: '11d ago • 02:15 PM',
                isCustomer: true,
              ),
              CustomerMessagePreview(
                sender: 'AI Autopilot',
                text: 'Your advisory report has been sent to your email.',
                time: '11d ago • 02:16 PM',
                isCustomer: false,
              ),
            ],
          ),
        ],
        createdAt: DateTime(2026, 9, 27),
      ),
    ]);
  }

  List<CustomerModel> get filteredCustomers {
    return _customers.where((customer) {
      // 1. Source / Channel filter
      if (_selectedSource != 'All Sources') {
        if (_selectedSource == 'Web Widget' &&
            customer.channel != CustomerChannel.webWidget &&
            customer.channel != CustomerChannel.webChat) {
          return false;
        }
        if (_selectedSource == 'WhatsApp' &&
            customer.channel != CustomerChannel.whatsApp) {
          return false;
        }
        if (_selectedSource == 'Facebook' &&
            customer.channel != CustomerChannel.facebook) {
          return false;
        }
        if (_selectedSource == 'Instagram' &&
            customer.channel != CustomerChannel.instagram) {
          return false;
        }
      }

      // 2. VIP Tier filter
      if (_selectedVipTier != 'All Tiers') {
        if (customer.vipTier.label != _selectedVipTier) {
          return false;
        }
      }

      // 3. Search query filter
      if (_searchQuery.isNotEmpty) {
        final query = _searchQuery.toLowerCase();
        final matchesName = customer.name.toLowerCase().contains(query);
        final matchesIdentifier =
            customer.identifier.toLowerCase().contains(query);
        final matchesTags = customer.tags.any(
          (t) => t.toLowerCase().contains(query),
        );
        final matchesChannel =
            customer.channel.label.toLowerCase().contains(query);

        if (!matchesName &&
            !matchesIdentifier &&
            !matchesTags &&
            !matchesChannel) {
          return false;
        }
      }

      return true;
    }).toList();
  }

  // Counts
  int get totalCustomersCount => _customers.length;
  int get platinumCount =>
      _customers.where((c) => c.vipTier == VipTier.platinum).length;
  int get standardCount =>
      _customers.where((c) => c.vipTier == VipTier.standard).length;

  // Actions
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedSource(String source) {
    _selectedSource = source;
    notifyListeners();
  }

  void setSelectedVipTier(String tier) {
    _selectedVipTier = tier;
    notifyListeners();
  }

  void addCustomer(CustomerModel customer) {
    _customers.insert(0, customer);
    notifyListeners();
  }

  void updateCustomer(CustomerModel updated) {
    final index = _customers.indexWhere((c) => c.id == updated.id);
    if (index != -1) {
      _customers[index] = updated;
      notifyListeners();
    }
  }

  void deleteCustomer(String customerId) {
    _customers.removeWhere((c) => c.id == customerId);
    notifyListeners();
  }
}
