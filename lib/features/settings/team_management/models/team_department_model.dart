class TeamDepartmentModel {
  final String id;
  final String name;
  final int employeeCount;

  const TeamDepartmentModel({
    required this.id,
    required this.name,
    required this.employeeCount,
  });

  TeamDepartmentModel copyWith({
    String? id,
    String? name,
    int? employeeCount,
  }) {
    return TeamDepartmentModel(
      id: id ?? this.id,
      name: name ?? this.name,
      employeeCount: employeeCount ?? this.employeeCount,
    );
  }
}
