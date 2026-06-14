import 'dart:convert';

class StudentModel{
      final String name;
      final double price;


      StudentModel({
          required this.name,
          required this.price

      });

      Map<String, dynamic> toJson(){
          return {
              'name' : name,
              'price' : price,
          };
      }

      factory StudentModel.fromJson(Map<String,dynamic> json){
            return StudentModel(
              name: json['name'],
                price: json['price']
                );
      }

      static String encoded(List<StudentModel> students) => json.encode(students.map((e)=> e.toJson()).toList());

      static List<StudentModel> decoded(String students) => (json.decode(students) as List<dynamic>).map((e) => StudentModel.fromJson(e)).toList();
}
