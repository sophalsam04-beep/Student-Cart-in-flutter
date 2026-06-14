import 'package:flutter/material.dart';
import 'package:self_learn7/model/student_model.dart';
import 'package:self_learn7/provider/student_provider.dart';
import 'package:self_learn7/screen/cart_student.dart';
import 'package:self_learn7/screen/student_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StudentScreen extends StatelessWidget {
  const StudentScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final studentprovider = Provider.of<StudentProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("View Students", style: TextStyle(fontSize: 30,color: Colors.black),),
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
                  itemCount: studentprovider.s.length,
                  itemBuilder: (context, index) {
                        final item = studentprovider.s[index];

                        return ListTile(
                          title: Text("${item.name}"),
                          subtitle: Text("${item.price}"),
                          trailing: IconButton(onPressed: (){
                            studentprovider.remmoveStudent(index);
                          }, icon: Icon(Icons.delete)),
                        );
                  },
            ),
          )
        ],
      ),
    );
  }
}
