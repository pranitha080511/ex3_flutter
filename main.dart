import 'package:flutter/material.dart';

void main() {
  runApp(StudentApp());
}

/* ------------------ MAIN APP ------------------ */
class StudentApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Record App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.green,
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: Colors.green),
      ),
      home: StudentHome(),
    );
  }
}

/* ------------------ STUDENT MODEL ------------------ */
class Student {
  String name;
  String roll;

  Student(this.name, this.roll);
}

/* ------------------ HOME SCREEN ------------------ */
class StudentHome extends StatefulWidget {
  @override
  _StudentHomeState createState() => _StudentHomeState();
}

class _StudentHomeState extends State<StudentHome> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController rollController = TextEditingController();

  List<Student> students = [];

  // Add new student
  void addStudent() {
    if (nameController.text.isEmpty || rollController.text.isEmpty) return;

    setState(() {
      students.add(Student(nameController.text, rollController.text));
      nameController.clear();
      rollController.clear();
    });
  }

  // Delete student
  void deleteStudent(int index) {
    setState(() {
      students.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50], // light green background
      appBar: AppBar(
        title: Text('Student Record Management'),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [

            // Name input
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Student Name',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),

            // Roll number input
            TextField(
              controller: rollController,
              decoration: InputDecoration(
                labelText: 'Roll Number',
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 10),

            // Add button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: addStudent,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green, // green button
                ),
                child: Text('Add Student'),
              ),
            ),

            SizedBox(height: 10),

            // Student list
            Expanded(
              child: students.isEmpty
                  ? Center(
                      child: Text(
                        'No Records Found',
                        style: TextStyle(fontSize: 16, color: Colors.green),
                      ),
                    )
                  : ListView.builder(
                      itemCount: students.length,
                      itemBuilder: (context, index) {
                        return Card(
                          color: Colors.green[100], // light green card
                          child: ListTile(
                            title: Text(students[index].name),
                            subtitle:
                                Text('Roll No: ${students[index].roll}'),
                            trailing: IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () => deleteStudent(index),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
