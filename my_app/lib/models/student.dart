import 'package:hive/hive.dart';

part 'student.g.dart';

@HiveType(typeId: 0)
class Student extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  int age;

  @HiveField(2)
  String studentClass;

  @HiveField(3)
  String address;

  @HiveField(4)
  String imagePath; 

  Student({
    required this.name,
    required this.age,
    required this.studentClass,
    required this.address,
    required this.imagePath,
  });

  get stuClass => null;
}
