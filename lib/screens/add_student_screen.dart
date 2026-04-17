import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';

import '../models/student.dart';
import '../services/student_service.dart';

class AddStudentScreen extends StatefulWidget {
  final Student? student;
  final int? index;

  const AddStudentScreen({super.key, this.student, this.index});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {

  final nameController = TextEditingController();
  final dobController = TextEditingController();
  final degreeController = TextEditingController();
  final genderController = TextEditingController();
  final departmentController = TextEditingController();
  final mobileController = TextEditingController();
  final markController = TextEditingController();

  File? _image;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();

    if (widget.student != null) {
      nameController.text = widget.student!.name;
      dobController.text = widget.student!.dob;
      degreeController.text = widget.student!.degree;
      genderController.text = widget.student!.gender;
      departmentController.text = widget.student!.department;
      mobileController.text = widget.student!.number.toString();
      markController.text = widget.student!.mark.toString();

      if (widget.student!.imagePath != null) {
        _image = File(widget.student!.imagePath!);
      }
    }
  }

  Future<void> pickFromCamera() async {
    final picked = await _picker.pickImage(source: ImageSource.camera);
    if (picked != null) {
      setState(() => _image = File(picked.path));
    }
  }

  Future<void> pickFromGallery() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _image = File(picked.path));
    }
  }

  void showPicker() {
    showModalBottomSheet(
      context: context,
      builder: (_) => Wrap(
        children: [
          ListTile(
            leading: Icon(Icons.camera),
            title: Text("Camera"),
            onTap: () {
              Navigator.pop(context);
              pickFromCamera();
            },
          ),
          ListTile(
            leading: Icon(Icons.image),
            title: Text("Gallery"),
            onTap: () {
              Navigator.pop(context);
              pickFromGallery();
            },
          ),
        ],
      ),
    );
  }

  void saveStudent() {
    if (nameController.text.isEmpty ||
        dobController.text.isEmpty ||
        genderController.text.isEmpty ||
        degreeController.text.isEmpty ||
        departmentController.text.isEmpty ||
        mobileController.text.isEmpty ||
        markController.text.isEmpty) {

      Fluttertoast.showToast(msg: "Fill all fields ❌");
      return;
    }

    final newStudent = Student(
      name: nameController.text,
      dob: dobController.text,
      degree: degreeController.text,
      gender: genderController.text,
      department: departmentController.text,
      number: int.tryParse(mobileController.text) ?? 0,
      mark: int.tryParse(markController.text) ?? 0,
      imagePath: _image?.path,
    );

    if (widget.index != null) {
      StudentService.students[widget.index!] = newStudent;
      Fluttertoast.showToast(msg: "Updated ✅");
    } else {
      StudentService.addStudent(newStudent);
      Fluttertoast.showToast(msg: "Saved ✅");
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.index != null ? "Edit Student" : "Add Student"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [

              GestureDetector(
                onTap: showPicker,
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.blue,
                  backgroundImage:
                  _image != null ? FileImage(_image!) : null,
                  child: _image == null
                      ? Icon(Icons.camera_alt, size: 40)
                      : null,
                ),
              ),

              SizedBox(height: 20),

              TextField(
                controller: nameController,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                    labelText: "Name",
                    border: OutlineInputBorder()),
              ),

              SizedBox(height: 16),

              TextField(
                controller: dobController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    labelText: "DOB",
                    border: OutlineInputBorder()),
              ),

              SizedBox(height: 16),

              TextField(
                controller: mobileController,
                keyboardType: TextInputType.number,
                maxLength: 10,
                decoration: InputDecoration(
                    labelText: "Mobile",
                    border: OutlineInputBorder()),
              ),

              SizedBox(height: 16),

              TextField(
                controller: genderController,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                    labelText: "Gender",
                    border: OutlineInputBorder()),
              ),

              SizedBox(height: 16),

              TextField(
                controller: degreeController,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                    labelText: "Degree",
                    border: OutlineInputBorder()),
              ),

              SizedBox(height: 16),

              TextField(
                controller: departmentController,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                    labelText: "Department",
                    border: OutlineInputBorder()),
              ),

              SizedBox(height: 16),

              TextField(
                controller: markController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    labelText: "Mark",
                    border: OutlineInputBorder()),
              ),

              SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                onPressed: saveStudent,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(widget.index != null ? "Update" : "Save",
                    style: TextStyle(fontSize: 18)),),
              ),
            ],
          ),
        ),
      ),
    );
  }
}