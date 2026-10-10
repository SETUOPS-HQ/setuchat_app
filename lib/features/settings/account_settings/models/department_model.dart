class DepartmentModel {
  final String id;
  final String name;
  final int employeeCount;

  const DepartmentModel({
    required this.id,
    required this.name,
    required this.employeeCount,
  });

  DepartmentModel copyWith({
    String? id,
    String? name,
    int? employeeCount,
  }) {
    return DepartmentModel(
      id: id ?? this.id,
      name: name ?? this.name,
      employeeCount: employeeCount ?? this.employeeCount,
    );
  }
}
