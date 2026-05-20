import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class datafetchtofire extends StatefulWidget {
  const datafetchtofire({super.key});

  @override
  State<datafetchtofire> createState() => _datafetchtofireState();
}

List<Map<String, dynamic>> list = [];

Future<void> fetchuser() async {
  try {
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection("newdata1")
        .get();
    list.clear();
    for (var i in snapshot.docs) {
      list.add(i.data() as Map<String, dynamic>);
    }
  } catch (e) {
    print(e.toString());
  }
}

class _datafetchtofireState extends State<datafetchtofire> {
  @override
  void initState() {
    super.initState();
    fetchuser();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("my app")),
        actions: [
          ElevatedButton(onPressed: fetchuser, child: Icon(Icons.refresh)),
        ],
      ),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (context, index) {
          final User = list[index];
          return Card(
            child: ListTile(
              title: Text(User['name'] ?? "not null"),
              subtitle: Text(User["age"]),
            ),
          );
        },
      ),
    );
  }
}
