import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/student.dart';
import 'student_detail_page.dart';

class StudentListPage extends StatefulWidget {
  @override
  State<StudentListPage> createState() => _StudentListPageState();
}

class _StudentListPageState extends State<StudentListPage> {
  final studentBox = Hive.box<Student>('students');
  final searchCtrl = TextEditingController();
  List<Student> searched = [];

  @override
  void initState() {
    super.initState();
    searched = studentBox.values.toList();
  }

  void onSearch(String query) {
    final students = studentBox.values.toList();
    setState(() {
      searched = students
          .where((s) => s.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(8),
          child: TextField(
            controller: searchCtrl,
            decoration: InputDecoration(
              hintText: 'Search by Name',
              suffixIcon: Icon(Icons.search),
            ),
            onChanged: onSearch,
          ),
        ),
        Expanded(
          child: ValueListenableBuilder(
            valueListenable: studentBox.listenable(),
            builder: (context, Box<Student> box, _) {
              final students = searched.isEmpty
                  ? box.values.toList()
                  : searched;
              return ListView.builder(
                itemCount: students.length,
                itemBuilder: (context, index) {
                  final s = students[index];
                  return ListTile(
                    leading: s.imagePath.isNotEmpty
                        ? CircleAvatar(backgroundImage: AssetImage(s.imagePath))
                        : CircleAvatar(child: Icon(Icons.person)),
                    title: Text(s.name),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => StudentDetailPage(student: s),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.all(8),
          child: ElevatedButton.icon(
            onPressed: () async {
              // Simple add dialog (expand as needed)
              String? name, image, stuClass, address;
              int? age;
              await showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text('Add Student'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        onChanged: (v) => name = v,
                        decoration: InputDecoration(hintText: 'Name'),
                      ),
                      TextField(
                        onChanged: (v) => age = int.tryParse(v),
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(hintText: 'Age'),
                      ),
                      TextField(
                        onChanged: (v) => stuClass = v,
                        decoration: InputDecoration(hintText: 'Class'),
                      ),
                      TextField(
                        onChanged: (v) => address = v,
                        decoration: InputDecoration(hintText: 'Address'),
                      ),
                      TextField(
                        onChanged: (v) => image = v,
                        decoration: InputDecoration(
                          hintText: 'Image name in assets',
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        if (name != null &&
                            age != null &&
                            stuClass != null &&
                            address != null &&
                            image != null) {
                          studentBox.add(
                            Student(
                              name: name!,
                              age: age!,
                              studentClass: stuClass!,
                              address: address!,
                              imagePath: image!,
                            ),
                          );
                          Navigator.pop(context);
                        }
                      },
                      child: Text('Add'),
                    ),
                  ],
                ),
              );
              setState(() {
                searched = studentBox.values.toList();
              });
            },
            icon: Icon(Icons.add),
            label: Text('Add Student'),
          ),
        ),
      ],
    );
  }
}
