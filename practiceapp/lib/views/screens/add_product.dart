import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:practiceapp/consts.dart';
import 'package:uuid/uuid.dart';

class AddProduct extends StatefulWidget {
  AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

var uuid = Uuid();

void AddUser(BuildContext context) async {
  try {
    FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
    String productId = uuid.v4();

    print(productId);
    Map<String, dynamic> userInfo = {
      "productName": nameController.text.trim(),
      "productId": productId,
      "productPrice": priceController.text.trim(),
      "productImage": imageController.text.trim(),
      "productDescription": descriptionController.text.trim(),
      "isAvailable": true,
    };
    await firebaseFirestore.collection("product").doc(productId).set(userInfo);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green,
        content: Center(
          child: Text(
            "Product Added Successfully",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );

    nameController.clear();
    imageController.clear();
    priceController.clear();
    descriptionController.clear();
  } catch (e) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green,
        content: Text(e.toString(), style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

TextEditingController nameController = TextEditingController();
TextEditingController priceController = TextEditingController();
TextEditingController descriptionController = TextEditingController();
TextEditingController imageController = TextEditingController();

class _AddProductState extends State<AddProduct> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          SizedBox(height: 10),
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

          SizedBox(height: 10),
          TextField(
            controller: priceController,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
              hintText: "Enter product PRice",
              labelText: "Product Price",
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: imageController,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
              hintText: "Enter your URL image",
              labelText: "Image URl",
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: descriptionController,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(50)),
              ),
              hintText: "description",
              labelText: "product description",
            ),
          ),
          SizedBox(height: 10),
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Appcolors.buttoncolor,
              ),

              onPressed: () {
                if (nameController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Text Field khali hai")),
                  );
                } else {
                  print("Submit Ho Gaya");
                }
                AddUser(context);
              },
              child: Text("Add Data", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
