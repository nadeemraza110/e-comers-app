import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:practiceapp/consts.dart';

class MyOrderScreen extends StatefulWidget {
  const MyOrderScreen({super.key});

  @override
  State<MyOrderScreen> createState() => _MyOrderScreenState();
}

class _MyOrderScreenState extends State<MyOrderScreen> {
  List<Map<String, dynamic>> orderlist = [];
  Future<void> orderdataget() async {
    FirebaseAuth auth = FirebaseAuth.instance;
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection("orders")
          .get();
      orderlist.clear();
      setState(() {});
      for (var i in snapshot.docs) {
        orderlist.add(i.data() as Map<String, dynamic>);
      }
    } catch (e) {}
  }

  @override
  void initState() {
    super.initState();
    orderdataget();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.background,
      appBar: AppBar(
        backgroundColor: Appcolors.background,
        title: Text("MY orders"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: orderlist.length,
              itemBuilder: (context, index) {
                final orderlist1 = orderlist[index];

                return Card(
                  margin: EdgeInsets.all(10),
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        // IMAGE FIX
                        Image.network(
                          orderlist1['productImage'] ?? '',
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
                              Text(orderlist1['productName'] ?? ""),
                              Text("RS: ${orderlist1['productPrice']}"),

                              Text("cart ${orderlist1["orderId"]}"),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
