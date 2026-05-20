import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:practiceapp/consts.dart';
import 'package:practiceapp/views/screens/product_detail_screen.dart';
import 'package:practiceapp/views/screens/drawer.dart';

class Home_Screen extends StatefulWidget {
  const Home_Screen({super.key});

  @override
  State<Home_Screen> createState() => _Home_ScreenState();
}

class _Home_ScreenState extends State<Home_Screen> {
  FirebaseAuth _auth = FirebaseAuth.instance;

  List<Map<String, dynamic>> list = [];

  @override
  void initState() {
    super.initState();
    fetchProduct();
  }

  Future<void> fetchProduct() async {
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection("product")
          .get();

      list.clear();

      for (var i in snapshot.docs) {
        list.add(i.data() as Map<String, dynamic>);
      }

      setState(() {});
    } catch (e) {
      print(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolors.background,

      appBar: AppBar(
        backgroundColor: Appcolors.background,
        title: Text(_auth.currentUser!.email.toString()),
        actions: [Icon(Icons.notification_add), SizedBox(width: 10)],
      ),

      drawer: drawercostom(),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // ===== BANNER IMAGE =====
            Image.asset(
              "online-store.webp",
              fit: BoxFit.cover,
              height: MediaQuery.of(context).size.height * 0.3,
              width: double.infinity,
            ),

            SizedBox(height: 10),

            // ===== CATEGORY HEADER =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Categories",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  TextButton(onPressed: () {}, child: Text("See All")),
                ],
              ),
            ),

            SizedBox(height: 15),

            // ===== CATEGORY SECTION =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Wrap(
                spacing: 20,
                runSpacing: 20,
                alignment: WrapAlignment.center,
                children: [
                  // ===== FOOTBALL =====
                  categoryWidget(
                    icon: Icons.sports_baseball_sharp,
                    title: "Football",
                  ),

                  // ===== FASHION =====
                  categoryWidget(
                    icon: FontAwesomeIcons.vest,
                    title: "Fashion",
                    isFaIcon: true,
                  ),

                  // ===== MOBILES =====
                  categoryWidget(icon: Icons.mobile_friendly, title: "Mobiles"),

                  // ===== COLLECTION =====
                  categoryWidget(icon: Icons.collections, title: "Collections"),
                ],
              ),
            ),

            SizedBox(height: 20),

            // ===== PRODUCT HEADER =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Products",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  TextButton(onPressed: () {}, child: Text("See All")),
                ],
              ),
            ),

            SizedBox(height: 10),

            // ===== PRODUCT GRID =====
            GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: EdgeInsets.all(10),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.75,
              ),
              itemCount: list.length,
              itemBuilder: (context, index) {
                Map product = list[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailScreen(
                          name: product["productName"],
                          image: product["productImage"],
                          prize: product["productPrice"],
                        ),
                      ),
                    );
                  },

                  child: Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(10),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),

                              child: Image.network(
                                product["productImage"],
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          SizedBox(height: 10),

                          Text(
                            product["productName"] ?? "No Name",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            product["productPrice"] ?? "",
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  // ===== CATEGORY WIDGET =====

  Widget categoryWidget({
    required dynamic icon,
    required String title,
    bool isFaIcon = false,
  }) {
    return Column(
      children: [
        Container(
          width: 75,
          height: 75,

          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(20),

            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),

          child: TextButton(
            onPressed: () {},

            child: isFaIcon
                ? FaIcon(icon, size: 35, color: Colors.blue)
                : Icon(icon, size: 40, color: Colors.black87),
          ),
        ),

        SizedBox(height: 5),

        Text(
          title,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
