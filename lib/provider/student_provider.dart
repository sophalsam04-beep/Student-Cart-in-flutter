import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:self_learn7/model/student_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StudentProvider extends ChangeNotifier{
      List<StudentModel> s = [];

      StudentProvider(){
        loadStudent();

      }

      Future<void> saveStudent() async{
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setString('students', StudentModel.encoded(s));
      }

      Future<void>addStudent(StudentModel students)async{
            s.add(students);
            await saveStudent();
            notifyListeners();
      }

      Future<void> remmoveStudent(int index) async{
          s.removeAt(index);
          await saveStudent();
          notifyListeners();
      }

      // caculate using to return type
      double get totalPrice{
          return s.fold(0, (sum, value)=> 
          sum + value.price,
          );
      }

      

      Future<void> loadStudent()async{
            SharedPreferences prefs = await SharedPreferences.getInstance();
            String? data = await prefs.getString('students');

            if(data != null){
                s = StudentModel.decoded(data);
                notifyListeners();
            }
        }

      
}