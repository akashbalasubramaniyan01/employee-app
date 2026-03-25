class Employee {
final String name;
final DateTime joiningDate;
final bool isActive;

Employee({
  required this.name,
  required this.joiningDate,
  required this.isActive,
});

factory Employee.fromJson(Map<String, dynamic> json) {
return Employee(
name: json['name'],
joiningDate: DateTime.parse(json['joining_date']),
isActive: json['is_active'] == 1,
);
}
}