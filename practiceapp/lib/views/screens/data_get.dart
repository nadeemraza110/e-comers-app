import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class datagetfirebase extends StatefulWidget {
  const datagetfirebase({super.key});

  @override
  State<datagetfirebase> createState() => _datagetfirebaseState();
}

class _datagetfirebaseState extends State<datagetfirebase> {
  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('category')
          .get();
      getdata.clear();
      for (var myonedocument in snapshot.docs) {
        getdata.add(myonedocument.data() as Map<String, dynamic>);
      }
    } catch (e) {
      print("Error: $e");
    }
  }

  List<Map<String, dynamic>> getdata = [];
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("data")),
      body: ListView.builder(
        itemCount: getdata.length,
        itemBuilder: (context, index) {
          final getdatauser = getdata[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: const Icon(Icons.person),
              title: Text(getdatauser['categoryName'] ?? 'No Name'),
              subtitle: Text(getdatauser['categoryId'].toString()),
            ),
          );
        },
      ),
    );
  }
}
