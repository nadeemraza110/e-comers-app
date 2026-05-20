import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:practiceapp/crud/userdata_fetch.dart';

class userdatafetch extends StatefulWidget {
  const userdatafetch({super.key});

  @override
  State<userdatafetch> createState() => _userdatafetchState();
}

class _userdatafetchState extends State<userdatafetch> {
  @override
  void initState() {
    super.initState();
    fetching();
  }

  List<Map<String, dynamic>> listdata = [];
  Future<void> fetching() async {
    try {
      QuerySnapshot user1 = await FirebaseFirestore.instance
          .collection("user1")
          .get();
      for (var i in user1.docs) {
        listdata.add(i.data() as Map<String, dynamic>);
      }
    } catch (e) {
      print("eroor");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("app")),
        actions: [
          ElevatedButton(onPressed: fetching, child: Icon(Icons.refresh)),
        ],
      ),
      body: ListView.builder(
        itemCount: listdata.length,
        itemBuilder: (context, index) {
          final listdata1 = listdata[index];
          return Card(
            color: Colors.blueGrey,
            elevation: 2,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.amberAccent,
                        Colors.blueAccent,
                        Colors.deepOrangeAccent,
                      ],
                    ),
                  ),
                  child: Column(
                    children: [
                      // Image.asset("123.jpg"),
                      Icon(Icons.add_a_photo, size: 50),
                      Row(
                        children: [
                          Text(
                            "full Name :${listdata1["fname"]} ${listdata1["lname"]}",
                          ),
                          SizedBox(width: 10),
                        ],
                      ),
                    ],
                  ),
                ),

                // Row(
                //   children: [
                //     Text(
                //       "full Name :${listdata1["fname"]} ${listdata1["lname"]}",
                //     ),
                //     SizedBox(width: 10),
                //   ],
                // ),
                Row(children: [Text("age: ${listdata1["age"]}")]),
                Row(children: [Text("Adress: ${listdata1["adress"]}")]),
                Row(children: [Text("phone Number: ${listdata1["phone"]}")]),
              ],
            ),
          );
        },
      ),
    );
  }
}
