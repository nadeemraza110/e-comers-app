import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:practiceapp/consts.dart';
import 'package:practiceapp/views/screens/add_product.dart';
import 'package:uuid/uuid.dart';

class ProductDetailScreen extends StatefulWidget {
  final String name;
  final String image;
  final String prize;

  ProductDetailScreen({
    super.key,
    required this.name,
    required this.image,
    required this.prize,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

var uuid = Uuid();

void AddUser(
  BuildContext context,
  String name,
  String price,
  String image,
) async {
  try {
    FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

    String productId = uuid.v4();

    FirebaseAuth _auth = FirebaseAuth.instance;

    Map<String, dynamic> userInfo = {
      "productName": name,
      "productId": productId,
      "productPrice": price,
      "productImage": image,
      'addedBy': _auth.currentUser!.email,
    };

    await firebaseFirestore
        .collection("addtocart")
        .doc(productId)
        .set(userInfo);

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
        backgroundColor: Colors.red,
        content: Text(e.toString(), style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

TextEditingController nameController = TextEditingController();

TextEditingController priceController = TextEditingController();

TextEditingController imageController = TextEditingController();

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.background,

      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Appcolors.background,

        title: Text(widget.name, overflow: TextOverflow.ellipsis),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // ===== IMAGE =====
              ClipRRect(
                borderRadius: BorderRadius.circular(20),

                child: Image.network(
                  widget.image,
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(height: 15),

              // ===== PRODUCT NAME =====
              Text(
                widget.name,

                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              // ===== PRICE =====
              Text(
                widget.prize,

                style: TextStyle(
                  fontSize: 22,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 10),

              // ===== STOCK =====
              Text(
                "Available in Stock",

                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),

              SizedBox(height: 20),

              // ===== DESCRIPTION TITLE =====
              Text(
                "Description",

                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 10),

              // ===== DESCRIPTION =====
              Text(
                "A watch is a portable timepiece designed to be worn on the wrist (wristwatch) or carried in a pocket (pocket watch), keeping consistent time despite the wearer's movement. It acts as a functional accessory.",

                style: TextStyle(fontSize: 16, height: 1.5),
              ),

              SizedBox(height: 15),

              Text(
                "Modern watches also include smart features, fitness tracking, notifications, and elegant designs for fashion and daily use.",

                style: TextStyle(fontSize: 16, height: 1.5),
              ),

              SizedBox(height: 30),

              // ===== BUTTON =====
              SizedBox(
                width: double.infinity,
                height: 60,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E40AF),

                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),

                  onPressed: () {
                    AddUser(context, widget.name, widget.prize, widget.image);
                  },

                  child: Text(
                    "Add to Cart",

                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
