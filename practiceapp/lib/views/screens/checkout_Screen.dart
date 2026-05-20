import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  List<Map<String, dynamic>> dataget = [];

  Future<void> datagetfirebase() async {
    FirebaseAuth auth = FirebaseAuth.instance;
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection("addtocart")
          .where('addedBy', isEqualTo: auth.currentUser!.email)
          .get();
      for (var i in snapshot.docs) {
        dataget.add(i.data() as Map<String, dynamic>);
      }
    } catch (e) {}
  }

  @override
  @override
  void initState() {
    super.initState();
    datagetfirebase();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("data")),
      body: ListView.builder(
        itemCount: dataget.length,
        itemBuilder: (context, index) {
          final product = dataget[index];
          return Card(
            margin: EdgeInsets.all(10),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  // IMAGE FIX
                  Image.network(
                    product['productImage'] ?? '',
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(Icons.image_not_supported, size: 60);
                    },
                  ),

                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(product['productName'] ?? ""),
                        Text("RS: ${product['productPrice']}"),
                        ElevatedButton(
                          onPressed: () {
                            try {
                              FirebaseAuth auth = FirebaseAuth.instance;

                              FirebaseFirestore firebaseFirestore =
                                  FirebaseFirestore.instance;
                              firebaseFirestore.collection('orders').doc().set({
                                'orderId': product['productId'],
                                'productName': product['productName'],
                                'productImage': product['productImage'],
                                'productPrice': product['productPrice'],
                                'orderBy': auth.currentUser!.email,
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Colors.green,
                                  content: Text(
                                    "Ordered Successfully",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              );
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Colors.green,
                                  content: Text(
                                    e.toString(),
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              );
                            }
                          },
                          child: Text("Buy"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
