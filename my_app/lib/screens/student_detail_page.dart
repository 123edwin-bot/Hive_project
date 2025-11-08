import 'package:flutter/material.dart';
import '../models/student.dart';
import 'package:hive_flutter/hive_flutter.dart';

class StudentDetailPage extends StatefulWidget {
  final Student student;
  const StudentDetailPage({super.key, required this.student});

  @override
  State<StudentDetailPage> createState() => _StudentDetailPageState();
}

class _StudentDetailPageState extends State<StudentDetailPage> {
  final _studentBox = Hive.box<Student>('students');
  late Student s;

  @override
  void initState() {
    super.initState();
    s = widget.student;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Student Details'),
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () async {
            
              String name = s.name,
                  stuClass = s.stuClass,
                  address = s.address,
                  image = s.imagePath;
              int age = s.age;
              await showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text('Edit Student'),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        onChanged: (v) => name = v,
                        controller: TextEditingController(text: name),
                        decoration: InputDecoration(hintText: 'Name'),
                      ),
                      TextField(
                        onChanged: (v) => age = int.tryParse(v) ?? age,
                        controller: TextEditingController(text: '$age'),
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(hintText: 'Age'),
                      ),
                      TextField(
                        onChanged: (v) => stuClass = v,
                        controller: TextEditingController(text: stuClass),
                        decoration: InputDecoration(hintText: 'Class'),
                      ),
                      TextField(
                        onChanged: (v) => address = v,
                        controller: TextEditingController(text: address),
                        decoration: InputDecoration(hintText: 'Address'),
                      ),
                      TextField(
                        onChanged: (v) => image = v,
                        controller: TextEditingController(text: image),
                        decoration: InputDecoration(hintText: 'Image'),
                      ),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        s.name = name;
                        s.age = age;
                        s.studentClass = stuClass;
                        s.address = address;
                        s.imagePath = image;
                        s.save();
                        Navigator.pop(context);
                        setState(() {});
                      },
                      child: Text('Update'),
                    ),
                  ],
                ),
              );
              setState(() {});
            },
          ),
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: () {
              s.delete();
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            s.imagePath.isNotEmpty
                ? CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage(s.imagePath),
                  )
                : CircleAvatar(radius: 50, child: Icon(Icons.person)),
            SizedBox(height: 20),
            Text('Name: ${s.name}', style: TextStyle(fontSize: 22)),
            Text('Age: ${s.age}', style: TextStyle(fontSize: 20)),
            Text('Class: ${s.stuClass}', style: TextStyle(fontSize: 20)),
            Text('Address: ${s.address}', style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
