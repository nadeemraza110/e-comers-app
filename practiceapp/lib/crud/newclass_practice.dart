import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:practiceapp/views/screens/product_detail_screen.dart';

class add_data1 {
  Future<void> adduser1({
    required String firstname,
    required String lastname,
    required String age,
    required String phone,
    required String adress,
    required String id,
  }) async {
    try {
      FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
      await firebaseFirestore.collection("123").doc(id).set({
        "fname": firstname,
        "lname": lastname,
        "age": age,
        "phone": phone,
        "adress": adress,
        "id": id,
      });
    } catch (e) {}
  }
}
