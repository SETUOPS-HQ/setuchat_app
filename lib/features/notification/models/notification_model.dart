import 'package:flutter/material.dart';

class NotificationItem {
  final String id;
  final String title;
  final String description;
  final String tag;
  final Color tagColor;
  final Color tagBgColor;
  final Color tagBorderColor;
  final String time;
  final bool isRead;
  final bool isInboxRelated;

  const NotificationItem({
    required this.id,
    required this.title,
    required this.description,
    required this.tag,
    required this.tagColor,
    required this.tagBgColor,
    required this.tagBorderColor,
    required this.time,
    required this.isRead,
    required this.isInboxRelated,
  });

  NotificationItem copyWith({
    String? id,
    String? title,
    String? description,
    String? tag,
    Color? tagColor,
    Color? tagBgColor,
    Color? tagBorderColor,
    String? time,
    bool? isRead,
    bool? isInboxRelated,
  }) {
    return NotificationItem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      tag: tag ?? this.tag,
      tagColor: tagColor ?? this.tagColor,
      tagBgColor: tagBgColor ?? this.tagBgColor,
      tagBorderColor: tagBorderColor ?? this.tagBorderColor,
      time: time ?? this.time,
      isRead: isRead ?? this.isRead,
      isInboxRelated: isInboxRelated ?? this.isInboxRelated,
    );
  }
}
