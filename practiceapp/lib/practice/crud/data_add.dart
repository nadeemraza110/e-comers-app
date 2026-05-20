import 'package:flutter/material.dart';
import 'package:practiceapp/crud/newclass_practice.dart';
import 'package:uuid/uuid.dart';
import 'package:uuid/v4.dart';

class dataaddpractice extends StatefulWidget {
  const dataaddpractice({super.key});

  @override
  State<dataaddpractice> createState() => _dataaddpracticeState();
}

TextEditingController nameController = TextEditingController();
TextEditingController lnamecontroller = TextEditingController();
TextEditingController agecontroller = TextEditingController();
TextEditingController phonecontroller = TextEditingController();
TextEditingController adresscontroller = TextEditingController();
add_data1 dataadd = add_data1();
var uuid = Uuid();

class _dataaddpracticeState extends State<dataaddpractice> {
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
                if (nameController.text.isEmpty ||
                    lnamecontroller.text.isEmpty ||
                    agecontroller.text.isEmpty ||
                    phonecontroller.text.isEmpty ||
                    adresscontroller.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Please fill all fields")),
                  );
                  return;
                }

                String id = uuid.v4();

                add_data1().adduser1(
                  firstname: nameController.text.trim(),
                  lastname: lnamecontroller.text.trim(),
                  age: agecontroller.text.trim(),
                  phone: phonecontroller.text.trim(),
                  adress: adresscontroller.text.trim(),
                  id: id,
                );
              },
              child: Text("Add Data", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
