import 'package:flutter/material.dart';
import 'package:self_learn7/model/student_model.dart';
import 'package:self_learn7/provider/student_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:self_learn7/screen/cart_student.dart';
import 'package:self_learn7/screen/student_screen.dart';

class CartStudent extends StatelessWidget {
  CartStudent({super.key});

  final List<StudentModel> students = [
    StudentModel(name: "Un virak", price: 500),
    StudentModel(name: "Chan samedy", price: 700),
    StudentModel(name: "sam sophal", price: 400),
    StudentModel(name: "Neang viechetra", price: 894),
    StudentModel(name: "Chan tola", price: 985),
    StudentModel(name: "Rith sokun", price: 899),
    StudentModel(name: "Vong sokmeng", price: 983),
    StudentModel(name: "leang sokpheaktra", price: 984),
    StudentModel(name: "Sae samsong", price: 555),
    StudentModel(name: "Vy bopha", price: 554),
    StudentModel(name: "Sea hengtong", price: 595),
  ];

  @override
  Widget build(BuildContext context) {
    final studentprovider = Provider.of<StudentProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Student Cart",
          style: TextStyle(fontSize: 30, color: Colors.black),
        ),
        actions: [
          IconButton(
            icon: Badge(
              label: Text(studentprovider.s.length.toString()),
              child: Icon(Icons.track_changes),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => StudentScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];

          return ListTile(
            title: Text("${student.name}"),
            subtitle: Text("${student.price}"),

            trailing: ElevatedButton(
              onPressed: () {
                studentprovider.addStudent(student);
              },
              child: const Text("Add"),
            ),
          );
        },
      ),
    );
  }
}
