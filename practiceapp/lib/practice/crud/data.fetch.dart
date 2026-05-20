import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

class fatchingdata extends StatefulWidget {
  const fatchingdata({super.key});

  @override
  State<fatchingdata> createState() => _fatchingdataState();
}

List<Map<String, dynamic>> userList = [];
List<String> docIds = [];

Future<void> dataget() async {
  try {
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection("123")
        .get();
    for (var i in snapshot.docs) {
      userList.add(i.data() as Map<String, dynamic>);
      docIds.add(i.id);
    }
  } catch (e) {}
}

void updatedata(String docIds) async {
  await FirebaseFirestore.instance.collection("123").doc(docIds).update({
    "fname": namecontroller.text,
    "age": agecontroller.text,
  });
}

TextEditingController namecontroller = TextEditingController();
TextEditingController agecontroller = TextEditingController();

class _fatchingdataState extends State<fatchingdata> {
  @override
  @override
  void initState() {
    super.initState();
    dataget();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("data")),
      body: ListView.builder(
        itemCount: userList.length,
        itemBuilder: (context, index) {
          final user = userList[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: const Icon(Icons.person),
              trailing: IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text("Edit Item"),
                        actions: [
                          TextField(
                            controller: namecontroller,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: "Enter Your Name",
                            ),
                          ),
                          SizedBox(height: 10),
                          TextField(
                            controller: agecontroller,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: "Enter Your age",
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              updatedata(docIds[index]);
                              Navigator.pop(context);
                              setState(() {
                                dataget();
                              });
                            },
                            child: Text("OK"),
                          ),
                        ],
                      );
                    },
                  );
                },
                icon: Icon(Icons.edit),
              ),

              title: Text(user['fname'] ?? 'No Name'),
              subtitle: Text(user["age"]),
            ),
          );
        },
      ),
    );
  }
}
