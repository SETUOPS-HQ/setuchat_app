enum TeamMemberStatus {
  active,
  invited,
  retired;

  String get label {
    switch (this) {
      case TeamMemberStatus.active:
        return 'Active';
      case TeamMemberStatus.invited:
        return 'Invited';
      case TeamMemberStatus.retired:
        return 'Retired';
    }
  }
}

enum TeamRole {
  admin,
  manager,
  agent,
  supervisor;

  String get label {
    switch (this) {
      case TeamRole.admin:
        return 'Admin';
      case TeamRole.manager:
        return 'Manager';
      case TeamRole.agent:
        return 'Agent';
      case TeamRole.supervisor:
        return 'Supervisor';
    }
  }
}

class TeamMemberModel {
  final String id;
  final String name;
  final String email;
  final String department;
  final TeamRole role;
  final int assignedChats;
  final int maxChats;
  final TeamMemberStatus status;
  final bool isOnline;

  const TeamMemberModel({
    required this.id,
    required this.name,
    required this.email,
    required this.department,
    required this.role,
    this.assignedChats = 0,
    this.maxChats = 10,
    this.status = TeamMemberStatus.active,
    this.isOnline = true,
  });

  String get avatarLetter =>
      name.trim().isNotEmpty ? name.trim()[0].toUpperCase() : 'U';

  TeamMemberModel copyWith({
    String? id,
    String? name,
    String? email,
    String? department,
    TeamRole? role,
    int? assignedChats,
    int? maxChats,
    TeamMemberStatus? status,
    bool? isOnline,
  }) {
    return TeamMemberModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      department: department ?? this.department,
      role: role ?? this.role,
      assignedChats: assignedChats ?? this.assignedChats,
      maxChats: maxChats ?? this.maxChats,
      status: status ?? this.status,
      isOnline: isOnline ?? this.isOnline,
    );
  }
}
