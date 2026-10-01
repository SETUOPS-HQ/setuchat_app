import 'package:flutter/material.dart';
import '../../../../core/base/base_view_model.dart';
import '../../../../gen/assets.gen.dart';
import '../models/inbox_conversation_model.dart';

class InboxViewModel extends BaseViewModel {
  final TextEditingController searchController = TextEditingController();

  ContactFilterType _selectedContactFilter = ContactFilterType.allContacts;
  ContactFilterType get selectedContactFilter => _selectedContactFilter;

  ChannelFilterType _selectedChannel = ChannelFilterType.all;
  ChannelFilterType get selectedChannel => _selectedChannel;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  late List<InboxConversationModel> _allConversations;

  InboxViewModel() {
    _initConversations();
  }

  void _initConversations() {
    _allConversations = [
      InboxConversationModel(
        id: '1',
        customerName: 'Mahmudul Rahman',
        lastMessage: 'ভাই এই প্রোডাক্ট এর কোয়ালিটি কেমন ?',
        time: '10:24 AM',
        channel: ChannelType.instagram,
        statusTag: 'AI Handling',
        categoryTag: 'Product Inquiry',
        unreadCount: 2,
        avatarPath: Assets.images.user.path,
        contactCategory: ContactFilterType.assignedToMe,
      ),
      InboxConversationModel(
        id: '2',
        customerName: 'Nusrat Jahan',
        lastMessage: 'Price koto?delivery charge..',
        time: '09:48 AM',
        channel: ChannelType.whatsapp,
        statusTag: 'Needs Human',
        categoryTag: 'Pricing',
        unreadCount: 1,
        avatarPath: Assets.images.user.path,
        contactCategory: ContactFilterType.needHuman,
      ),
      InboxConversationModel(
        id: '3',
        customerName: 'Tech Valley BD',
        lastMessage: 'Do you have any discount?',
        time: '09:12 AM',
        channel: ChannelType.webchat,
        statusTag: 'Human handled',
        categoryTag: 'Bulk order',
        unreadCount: 3,
        avatarPath: Assets.images.user.path,
        contactCategory: ContactFilterType.orderRequest,
      ),
      InboxConversationModel(
        id: '4',
        customerName: 'Omicha Parvin',
        lastMessage: 'ভাই এই প্রোডাক্ট এর দাম কত ?',
        time: 'Yesterday',
        channel: ChannelType.facebook,
        statusTag: 'AI Handling',
        categoryTag: 'Pricing',
        unreadCount: 0,
        avatarPath: Assets.images.user.path,
        contactCategory: ContactFilterType.unreplied,
      ),
      InboxConversationModel(
        id: '5',
        customerName: 'Fariha Islam',
        lastMessage: 'Return policy কি ?',
        time: 'Yesterday',
        channel: ChannelType.whatsapp,
        statusTag: 'Resolved',
        categoryTag: 'Support',
        unreadCount: 0,
        avatarPath: Assets.images.user.path,
        contactCategory: ContactFilterType.resolved,
      ),
    ];
  }

  List<InboxConversationModel> get filteredConversations {
    return _allConversations.where((conv) {
      // 1. Channel Filter
      if (_selectedChannel != ChannelFilterType.all) {
        if (conv.channel.name != _selectedChannel.name) {
          return false;
        }
      }

      // 2. Contact Filter (if not 'allContacts')
      if (_selectedContactFilter != ContactFilterType.allContacts) {
        if (conv.contactCategory != _selectedContactFilter) {
          // Check matching logic for categories
          if (_selectedContactFilter == ContactFilterType.needHuman &&
              conv.statusTag.toLowerCase().contains('need human')) {
            // match
          } else if (_selectedContactFilter == ContactFilterType.resolved &&
              conv.statusTag.toLowerCase() == 'resolved') {
            // match
          } else if (conv.contactCategory != _selectedContactFilter) {
            return false;
          }
        }
      }

      // 3. Search Query
      if (_searchQuery.trim().isNotEmpty) {
        final query = _searchQuery.toLowerCase();
        final nameMatches = conv.customerName.toLowerCase().contains(query);
        final messageMatches = conv.lastMessage.toLowerCase().contains(query);
        final tagMatches = conv.statusTag.toLowerCase().contains(query) ||
            conv.categoryTag.toLowerCase().contains(query);
        if (!nameMatches && !messageMatches && !tagMatches) {
          return false;
        }
      }

      return true;
    }).toList();
  }

  void setContactFilter(ContactFilterType filter) {
    if (_selectedContactFilter != filter) {
      _selectedContactFilter = filter;
      notifyListeners();
    }
  }

  void setChannelFilter(ChannelFilterType channel) {
    if (_selectedChannel != channel) {
      _selectedChannel = channel;
      notifyListeners();
    }
  }

  void onSearchChanged(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void clearSearch() {
    searchController.clear();
    _searchQuery = '';
    notifyListeners();
  }

  void refresh() {
    _initConversations();
    notifyListeners();
  }

  void markAsRead(String id) {
    final index = _allConversations.indexWhere((c) => c.id == id);
    if (index != -1 && _allConversations[index].unreadCount > 0) {
      _allConversations[index] =
          _allConversations[index].copyWith(unreadCount: 0);
      notifyListeners();
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
