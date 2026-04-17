class Student {
  String name;
  String dob;
  String gender;
  String degree;
  String department;
  int mark;
  String? imagePath;
  int number;


  Student({
    required this.name,
    required this.dob,
    required this.gender,
    required this.degree,
    required this.department,
    required this.mark,
    required this.number,
    this.imagePath,
  });
}