import 'dart:math';
import 'package:flutter/foundation.dart';
import '../models/team_department_model.dart';
import '../models/team_member_model.dart';

class TeamManagementViewModel extends ChangeNotifier {
  // 1. Members
  final List<TeamMemberModel> _members = [
    const TeamMemberModel(
      id: 'member_1',
      name: 'faiaz hasan',
      email: 'faiazzhasan@gmail.com',
      department: 'Administration',
      role: TeamRole.admin,
      assignedChats: 0,
      maxChats: 10,
      status: TeamMemberStatus.active,
      isOnline: true,
    ),
  ];

  List<TeamMemberModel> get allMembers => List.unmodifiable(_members);

  // 2. Departments
  final List<TeamDepartmentModel> _departments = [
    const TeamDepartmentModel(
      id: 'dept_1',
      name: 'Administration',
      employeeCount: 1,
    ),
    const TeamDepartmentModel(
      id: 'dept_2',
      name: 'Customer Support',
      employeeCount: 0,
    ),
    const TeamDepartmentModel(
      id: 'dept_3',
      name: 'Sales & Onboarding',
      employeeCount: 0,
    ),
  ];

  List<TeamDepartmentModel> get allDepartments => List.unmodifiable(_departments);

  // 3. Filters & State
  int _selectedTabIndex = 0; // 0: Employees, 1: Departments
  int get selectedTabIndex => _selectedTabIndex;

  TeamMemberStatus _selectedStatusFilter = TeamMemberStatus.active;
  TeamMemberStatus get selectedStatusFilter => _selectedStatusFilter;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  void setTabIndex(int index) {
    if (_selectedTabIndex != index) {
      _selectedTabIndex = index;
      notifyListeners();
    }
  }

  void setStatusFilter(TeamMemberStatus status) {
    if (_selectedStatusFilter != status) {
      _selectedStatusFilter = status;
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Filtered members
  List<TeamMemberModel> get filteredMembers {
    return _members.where((member) {
      // Status filter
      final matchesStatus = member.status == _selectedStatusFilter;

      // Search query filter
      final q = _searchQuery.trim().toLowerCase();
      final matchesSearch = q.isEmpty ||
          member.name.toLowerCase().contains(q) ||
          member.email.toLowerCase().contains(q) ||
          member.department.toLowerCase().contains(q);

      return matchesStatus && matchesSearch;
    }).toList();
  }

  // Filtered departments
  List<TeamDepartmentModel> get filteredDepartments {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return _departments;
    return _departments
        .where((dept) => dept.name.toLowerCase().contains(q))
        .toList();
  }

  // Actions
  void inviteMember({
    required String name,
    required String email,
    required TeamRole role,
    required String department,
    required String temporaryPassword,
  }) {
    final newMember = TeamMemberModel(
      id: 'member_${DateTime.now().millisecondsSinceEpoch}',
      name: name.trim(),
      email: email.trim(),
      department: department,
      role: role,
      assignedChats: 0,
      maxChats: 10,
      status: TeamMemberStatus.active,
      isOnline: false,
    );

    _members.add(newMember);

    // Update department count if matching
    final deptIndex = _departments.indexWhere((d) => d.name == department);
    if (deptIndex != -1) {
      _departments[deptIndex] = _departments[deptIndex].copyWith(
        employeeCount: _departments[deptIndex].employeeCount + 1,
      );
    }

    notifyListeners();
  }

  void removeMember(String id) {
    final member = _members.firstWhere((m) => m.id == id, orElse: () => _members.first);
    final deptIndex = _departments.indexWhere((d) => d.name == member.department);
    if (deptIndex != -1 && _departments[deptIndex].employeeCount > 0) {
      _departments[deptIndex] = _departments[deptIndex].copyWith(
        employeeCount: _departments[deptIndex].employeeCount - 1,
      );
    }
    _members.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  void updateMemberStatus(String id, TeamMemberStatus status) {
    final index = _members.indexWhere((m) => m.id == id);
    if (index != -1) {
      _members[index] = _members[index].copyWith(status: status);
      notifyListeners();
    }
  }

  void addDepartment(String name) {
    if (name.trim().isEmpty) return;
    _departments.add(
      TeamDepartmentModel(
        id: 'dept_${DateTime.now().millisecondsSinceEpoch}',
        name: name.trim(),
        employeeCount: 0,
      ),
    );
    notifyListeners();
  }

  void removeDepartment(String id) {
    _departments.removeWhere((d) => d.id == id);
    notifyListeners();
  }

  // Random password generator matching screenshot "6MwvomBg!89r"
  String generateRandomPassword() {
    const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#%^&*';
    final rnd = Random();
    return String.fromCharCodes(
      Iterable.generate(
        12,
        (_) => chars.codeUnitAt(rnd.nextInt(chars.length)),
      ),
    );
  }
}
