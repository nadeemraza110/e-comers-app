import 'package:flutter/material.dart';

class WatchPage extends StatelessWidget {
  WatchPage({super.key});

  final List<Map<String, dynamic>> watchList = [
    {
      "name": "Walton Watch 10",
      "price": "700",
      "oldPrice": "1200",
      "discount": "-42%",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR2I9QWSHBgmE7l8_eX9Nx0MqIYhXQwwNKNOA&s",
    },
    {
      "name": "Apple Watch",
      "price": "1200",
      "oldPrice": "2000",
      "discount": "-40%",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTp5gJhJGcRhPJzKebpJolER6TyzMRfc3f-9Q&s",
    },
    {
      "name": "Oraimo Watch",
      "price": "500",
      "oldPrice": "1500",
      "discount": "-67%",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTp5gJhJGcRhPJzKebpJolER6TyzMRfc3f-9Q&s",
    },
    {
      "name": "HUAWEI WATCH",
      "price": "800",
      "oldPrice": "1600",
      "discount": "-43%",
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTp5gJhJGcRhPJzKebpJolER6TyzMRfc3f-9Q&s",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text("Watch", style: TextStyle(color: Colors.black)),
        centerTitle: true,
        leading: Icon(Icons.arrow_back, color: Colors.black),
      ),

      body: Padding(
        padding: EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: watchList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.65,
          ),
          itemBuilder: (context, index) {
            final item = watchList[index];

            return Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.pink,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          item["discount"],
                          style: TextStyle(color: Colors.white, fontSize: 11),
                        ),
                      ),
                      Icon(Icons.favorite_border),
                    ],
                  ),

                  SizedBox(height: 8),

                  Expanded(
                    child: Center(
                      child: Image.network(item["image"], height: 100),
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    item["name"],
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 5),

                  Row(
                    children: [
                      Text(
                        "Rs:${item["price"]}",
                        style: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 6),
                      Text(
                        "Rs:${item["oldPrice"]}",
                        style: TextStyle(
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
