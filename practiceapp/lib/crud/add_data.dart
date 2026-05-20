import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:practiceapp/crud/class_add_data.dart';
import 'package:practiceapp/crud/newclass_practice.dart';
import 'package:practiceapp/practice/crud/data_add.dart';

class AddDataToFireStore extends StatefulWidget {
  const AddDataToFireStore({super.key});

  @override
  State<AddDataToFireStore> createState() => _AddDataToFireStoreState();
}

class _AddDataToFireStoreState extends State<AddDataToFireStore> {
  // void AddUser() async {
  //   FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  //   Map<String, dynamic> userInfo = {
  //     "name": nameController.text,
  //     "age": agecontroller.text,
  //     "phone": phonecontroller.text,
  //     "adress": adresscontroller.text,
  //   };
  //   await firebaseFirestore.collection("newdata").add(userInfo);
  //   nameController.clear();
  //   agecontroller.clear();
  //   phonecontroller.clear();
  //   adresscontroller.clear();
  //   ScaffoldMessenger.of(
  //     context,
  //   ).showSnackBar(const SnackBar(content: Text("Your msg submitted seccesfull")));
  // }

  TextEditingController nameController = TextEditingController();
  TextEditingController lnamecontroller = TextEditingController();
  TextEditingController agecontroller = TextEditingController();
  TextEditingController phonecontroller = TextEditingController();
  TextEditingController adresscontroller = TextEditingController();
  // add_data data = add_data();
  // void Adduser() async {
  //   data.adduser(
  //     name: nameController.text,
  //     age: agecontroller.text,
  //     phone: phonecontroller.text,
  //     address: adresscontroller.text,
  //   );
  // }
  add_data1 add_data2 = add_data1();
  void user() async {
    String id = uuid.v4();
    add_data2.adduser1(
      firstname: nameController.text,
      lastname: lnamecontroller.text,
      age: agecontroller.text,
      phone: phonecontroller.text,
      adress: adresscontroller.text,
      id: id,
    );
    nameController.clear();
    agecontroller.clear();
    phonecontroller.clear();
    adresscontroller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        title: Text("Add Data Screen"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            controller: nameController,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
              hintText: "Enter your name",
              labelText: "Name",
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: lnamecontroller,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
              hintText: "Enter your name",
              labelText: "last Name",
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: agecontroller,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
              labelText: "age",
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: phonecontroller,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
              labelText: "phone",
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: adresscontroller,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
              labelText: "adress",
            ),
          ),
          SizedBox(height: 10),
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
              ),

              onPressed: () {
                user();
              },
              child: Text("Add Data", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
