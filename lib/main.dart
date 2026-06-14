import 'package:flutter/material.dart';
import 'package:self_learn7/model/student_model.dart';
import 'package:self_learn7/provider/student_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:self_learn7/screen/cart_student.dart';

void main(List<String> args) {
  runApp(
    ChangeNotifierProvider<StudentProvider>(
      create: (context) => StudentProvider(),
      child: App(),
    ),
  );
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Homepage(),
    );
  }
}

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: CartStudent());
  }
}
