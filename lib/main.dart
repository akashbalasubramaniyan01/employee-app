import 'package:flutter/material.dart';
import 'api_service/api_service.dart';
import 'models/employee.dart';


void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: EmployeeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class EmployeeScreen extends StatefulWidget {
  @override
  _EmployeeScreenState createState() => _EmployeeScreenState();
}

class _EmployeeScreenState extends State<EmployeeScreen> {
  late Future<List<Employee>> employees;

  @override
  void initState() {
    super.initState();
    employees = ApiService.fetchEmployees();
  }

  bool isEligible(Employee emp) {
    final now = DateTime.now();
    final years = now.difference(emp.joiningDate).inDays ~/ 365;

    return years >= 5 && emp.isActive;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Employees")),
      body: FutureBuilder<List<Employee>>(
        future: employees,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final data = snapshot.data!;
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final emp = data[index];
                final eligible = isEligible(emp);

                return Card(
                  color: eligible ? Colors.green[200] : Colors.white,
                  child: ListTile(
                    title: Text(emp.name),
                    subtitle: Text(
                        "Joined: ${emp.joiningDate.toString().split(' ')[0]}"),
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(child: Text("Error loading data"));
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}