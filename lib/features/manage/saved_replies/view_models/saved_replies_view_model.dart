import 'package:flutter/foundation.dart';
import '../models/saved_reply_model.dart';

class SavedRepliesViewModel extends ChangeNotifier {
  final List<SavedReplyModel> _replies = [
    SavedReplyModel(
      id: 'sr_1',
      title: 'Checking',
      shortcut: '/check',
      content:
          'Mr {customer_name} please confirm your {company_name} and {order_id}',
      visibility: SavedReplyVisibility.teamShared,
      createdAt: DateTime(2026, 9, 28),
      dateFormatted: 'Sep 28, 2026',
    ),
    SavedReplyModel(
      id: 'sr_2',
      title: 'Dam koto',
      shortcut: '/price?',
      content: 'dam 150 taka shudhu matro {customer_name} sir apnar jonno.',
      visibility: SavedReplyVisibility.teamShared,
      createdAt: DateTime(2026, 9, 27),
      dateFormatted: 'Sep 27, 2026',
    ),
    SavedReplyModel(
      id: 'sr_3',
      title: 'Delivery Information',
      shortcut: '/delivery',
      content:
          'Hello {customer_name}, your order #{order_id} will be delivered within 24-48 hours by our courier partner.',
      visibility: SavedReplyVisibility.teamShared,
      createdAt: DateTime(2026, 9, 25),
      dateFormatted: 'Sep 25, 2026',
    ),
    SavedReplyModel(
      id: 'sr_4',
      title: 'Bank Payment Info',
      shortcut: '/bank',
      content:
          'Please transfer the total amount to City Bank A/C: 1502938102, Name: {company_name}.',
      visibility: SavedReplyVisibility.onlyMe,
      createdAt: DateTime(2026, 9, 20),
      dateFormatted: 'Sep 20, 2026',
    ),
  ];

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  List<SavedReplyModel> get allReplies => List.unmodifiable(_replies);

  int get totalCount => _replies.length;

  List<SavedReplyModel> get filteredReplies {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) {
      return List.unmodifiable(_replies);
    }

    return _replies.where((reply) {
      final titleMatch = reply.title.toLowerCase().contains(query);
      final shortcutMatch = reply.shortcut.toLowerCase().contains(query);
      final contentMatch = reply.content.toLowerCase().contains(query);
      return titleMatch || shortcutMatch || contentMatch;
    }).toList();
  }

  void setSearchQuery(String query) {
    if (_searchQuery != query) {
      _searchQuery = query;
      notifyListeners();
    }
  }

  void clearSearch() {
    if (_searchQuery.isNotEmpty) {
      _searchQuery = '';
      notifyListeners();
    }
  }

  void addReply(SavedReplyModel reply) {
    _replies.insert(0, reply);
    notifyListeners();
  }

  void updateReply(SavedReplyModel updatedReply) {
    final index = _replies.indexWhere((r) => r.id == updatedReply.id);
    if (index != -1) {
      _replies[index] = updatedReply;
      notifyListeners();
    }
  }

  void deleteReply(String id) {
    _replies.removeWhere((r) => r.id == id);
    notifyListeners();
  }
}
