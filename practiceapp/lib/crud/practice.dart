import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:practiceapp/consts.dart';
import 'package:practiceapp/views/screens/add_category.dart';
import 'package:uuid/uuid.dart';

class Practiceapp extends StatefulWidget {
  const Practiceapp({super.key});

  @override
  State<Practiceapp> createState() => _PracticeappState();
}

var uuid = Uuid();
void addcategory(BuildContext context) async {
  try {
    FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
    String categoryId = uuid.v4();
    Map<String, dynamic> categoryInfo = {
      "categoryId": categoryId,
      "categoryName": categoryController.text.trim(),
    };
    await firebaseFirestore
        .collection("category")
        .doc(categoryId)
        .set(categoryInfo);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green,
        content: Center(
          child: Text(
            "Category Added Successfully",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green,
        content: Text(e.toString(), style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

TextEditingController categoriescontroller = TextEditingController();

class _PracticeappState extends State<Practiceapp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          SizedBox(height: 10),
          TextField(
            controller: categoriescontroller,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
              hintText: "Enter Category name",
              labelText: "Enter Category Name",
            ),
          ),

          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Appcolors.primary,
              ),

              onPressed: () {
                if (categoriescontroller.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Text Field khali hai")),
                  );
                } else {
                  print("Submit Ho Gaya");
                }
                addCategory(context);
              },
              child: Text(
                "Add Category",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
