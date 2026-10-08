import 'package:intl/intl.dart';

enum SavedReplyVisibility {
  teamShared(
    label: 'Team Shared',
    badgeText: 'Shared',
    description: 'Available to all staff',
  ),
  onlyMe(
    label: 'Only Me',
    badgeText: 'Private',
    description: 'Private response',
  );

  final String label;
  final String badgeText;
  final String description;

  const SavedReplyVisibility({
    required this.label,
    required this.badgeText,
    required this.description,
  });
}

class SavedReplyModel {
  final String id;
  final String title;
  final String shortcut;
  final String content;
  final SavedReplyVisibility visibility;
  final DateTime createdAt;
  final String? dateFormatted;

  const SavedReplyModel({
    required this.id,
    required this.title,
    required this.shortcut,
    required this.content,
    this.visibility = SavedReplyVisibility.teamShared,
    required this.createdAt,
    this.dateFormatted,
  });

  String get displayDate {
    if (dateFormatted != null && dateFormatted!.isNotEmpty) {
      return dateFormatted!;
    }
    return DateFormat('MMM d, yyyy').format(createdAt);
  }

  String get formattedShortcut {
    final clean = shortcut.trim();
    if (clean.isEmpty) return '/';
    if (clean.startsWith('/')) return clean;
    return '/$clean';
  }

  SavedReplyModel copyWith({
    String? id,
    String? title,
    String? shortcut,
    String? content,
    SavedReplyVisibility? visibility,
    DateTime? createdAt,
    String? dateFormatted,
  }) {
    return SavedReplyModel(
      id: id ?? this.id,
      title: title ?? this.title,
      shortcut: shortcut ?? this.shortcut,
      content: content ?? this.content,
      visibility: visibility ?? this.visibility,
      createdAt: createdAt ?? this.createdAt,
      dateFormatted: dateFormatted ?? this.dateFormatted,
    );
  }
}
