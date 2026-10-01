import 'package:flutter/material.dart';
import '../../../../core/base/base_view_model.dart';
import '../models/notification_model.dart';

enum NotificationFilter { all, unread }

class NotificationViewModel extends BaseViewModel {
  NotificationFilter _selectedFilter = NotificationFilter.all;
  NotificationFilter get selectedFilter => _selectedFilter;

  List<NotificationItem> _notifications = [
    const NotificationItem(
      id: '1',
      title: 'Trial Expired: softvence',
      description:
          'Free trial or subscription has expired. AI auto-reply is paused until your plan is upgraded.',
      tag: 'Escalation',
      tagColor: Color(0xFFFFB300),
      tagBgColor: Color(0xFF2E2210),
      tagBorderColor: Color(0xFF6B4D1A),
      time: '3h ago',
      isRead: true,
      isInboxRelated: true,
    ),
    const NotificationItem(
      id: '2',
      title: 'Meta Delivery Failed',
      description:
          "Message to Faiaz Hasan could not be delivered via facebook. The user's messaging window may have closed or token expired.",
      tag: 'Escalation',
      tagColor: Color(0xFFFFB300),
      tagBgColor: Color(0xFF2E2210),
      tagBorderColor: Color(0xFF6B4D1A),
      time: '29 Sept',
      isRead: false,
      isInboxRelated: true,
    ),
    const NotificationItem(
      id: '3',
      title: 'Payment Submitted: Growth Pro',
      description:
          'Merchant submitted 6,999 BDT via BKASH (TrxID: 9X71K29L0). Payment verified & plan renewed.',
      tag: 'Billing',
      tagColor: Color(0xFFB388FF),
      tagBgColor: Color(0xFF21163A),
      tagBorderColor: Color(0xFF4C2F8A),
      time: '27 Sept',
      isRead: true,
      isInboxRelated: false,
    ),
    const NotificationItem(
      id: '4',
      title: 'WhatsApp Channel Reconnected',
      description:
          'WhatsApp Cloud API webhook successfully re-established for business account. Incoming messages active.',
      tag: 'System',
      tagColor: Color(0xFF29B6F6),
      tagBgColor: Color(0xFF0F2C45),
      tagBorderColor: Color(0xFF1E527D),
      time: '25 Sept',
      isRead: true,
      isInboxRelated: false,
    ),
  ];

  List<NotificationItem> get notifications => _notifications;

  List<NotificationItem> get filteredNotifications {
    if (_selectedFilter == NotificationFilter.unread) {
      return _notifications.where((item) => !item.isRead).toList();
    }
    return _notifications;
  }

  int get totalCount => _notifications.length;

  int get unreadCount => _notifications.where((item) => !item.isRead).length;

  void setFilter(NotificationFilter filter) {
    if (_selectedFilter != filter) {
      _selectedFilter = filter;
      notifyListeners();
    }
  }

  void markAllAsRead() {
    _notifications = _notifications
        .map((item) => item.copyWith(isRead: true))
        .toList();
    notifyListeners();
  }

  void toggleReadStatus(String id) {
    _notifications = _notifications.map((item) {
      if (item.id == id) {
        return item.copyWith(isRead: !item.isRead);
      }
      return item;
    }).toList();
    notifyListeners();
  }

  void markAsRead(String id) {
    _notifications = _notifications.map((item) {
      if (item.id == id && !item.isRead) {
        return item.copyWith(isRead: true);
      }
      return item;
    }).toList();
    notifyListeners();
  }
}
