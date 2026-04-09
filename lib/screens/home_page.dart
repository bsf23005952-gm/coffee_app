import 'package:coo/widgets/card.dart';
import 'package:coo/widgets/second_cart.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class HomePage extends StatelessWidget {
  HomePage({super.key});
  // ignore: non_constant_identifier_names
  List Names = [
    "Cappuccieno",
    "Espresso",
    "Latte",
    "Flat Wallio",
    "Cappuccieno",
    "Espresso",
    "Latte",
    "Flat Wallio",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled, size: 30, color: Colors.white),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag, size: 30, color: Colors.white),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite, size: 30, color: Colors.white),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.notifications_active,
              size: 30,
              color: Colors.white,
            ),
            label: "",
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        
                    // ignore: deprecated_member_use
                        color: Colors.grey.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        Icons.apps_outlined,
                        
                    // ignore: deprecated_member_use
                        color: Colors.grey.withOpacity(0.5),
                      ),
                    ),
                    Container(
                      height: 40,
                      width: 40,
                      decoration: BoxDecoration(
                        
                    // ignore: deprecated_member_use
                        color: Colors.grey.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                        image: DecorationImage(
                          image: AssetImage("assets/coffee1.jpg"),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Text(
                  "Find the best \ncoffee for you",
                  style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 30),
                Container(
                  height: 55,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    
                    // ignore: deprecated_member_use
                    color: Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.search,
                          size: 30,
                    // ignore: deprecated_member_use
                          color: Colors.grey.withOpacity(0.7),
                        ),
                        Expanded(
                          child: TextFormField(
                            decoration: InputDecoration(
                              hint: Text(
                                "Search any coffee",
                                style: TextStyle(
                                  fontSize: 20,
                    // ignore: deprecated_member_use
                                  color: Colors.grey.withOpacity(0.7),
                                ),
                              ),
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20),
                Container(
                  height: 40,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    // ignore: deprecated_member_use
                    color: Colors.grey.withOpacity(0.009),

                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: Names.length,
                    itemBuilder: (context, index) => Container(
                      margin: EdgeInsets.only(right: 10),
                      height: 40,
                      width: 110,
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.019),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          Names[index],
                          style: TextStyle(
                            color: index == 0 ? Colors.orange : Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  height: 300,
                  width: double.infinity,
                  // decoration: BoxDecoration(color: Colors.red),
                  child: ListView.separated(
                    itemCount: 5,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return Expanded(child: Product());
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(width: 10);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 8.0,
                    right: 8.0,
                    top: 16.0,
                  ),
                  child: Text(
                    "Special For You",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 20),
                Container(
                  height: 400,
                  width: double.infinity,

                  child: ListView.separated(
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      return Expanded(child: SecondCart());
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(height: 10);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
