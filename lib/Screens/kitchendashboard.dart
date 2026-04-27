// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, sort_child_properties_last, avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Screens/inventory.dart';
import 'package:flutter_application_1/Screens/kitchendisplay.dart';
import 'package:flutter_application_1/Screens/vendor.dart';

const Color colorred = Color.fromARGB(255, 147, 24, 24);

void main() {
  runApp(Kitchendashboard());
}

class Kitchendashboard extends StatefulWidget {
  const Kitchendashboard({super.key});
  @override
  State<Kitchendashboard> createState() => _KitchendashboardState();
}

class _KitchendashboardState extends State<Kitchendashboard> {
  String selectedButton = "Kitchen dashboard";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(useMaterial3: false),
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          iconTheme: IconThemeData(color: Colors.black, size: 30),
        ),
        drawer: _drawer(),

        body: Container(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Kitchen dashboard",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 30),
                  _vendorcard("Waste this week", "42 KG"),
                  SizedBox(height: 30),
                  _vendorcard("Most wanted Item", "Rice"),
                  SizedBox(height: 30),
                  _vendorcard("Peak Waste Day", "Tuesday"),
                  SizedBox(height: 60),

                  SizedBox(
                    width: 200,
                    child: Text(
                      "Decision Support Insight",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),

                  mytext("You are wasting too much rice on Tuesday."),
                  SizedBox(height: 15),

                  mytext("Try reducing the prepared quantity by 15% to 20%"),
                  SizedBox(height: 15),

                  mytext(
                    "to avoid unnecessary waste and improve inventory efficiency.",
                  ),

                  SizedBox(height: 60),
                  button(),
                  SizedBox(height: 60),
                  SizedBox(
                    width: 200,
                    child: Text(
                      "Decision Support Insight",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  mytext(
                    "Rice waste increased compared to last week, especially after high-demand lunch periods.",
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    width: 300,
                    child: Text(
                      "Updated 2 hours ago",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w200,
                      ),
                    ),
                  ),
                  SizedBox(height: 60),
                  SizedBox(
                    width: 200,
                    child: Text(
                      "Recommendation",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),

                  mytext(
                    "Prepare smaller rice batches on Tuesdays and monitor pickup orders before refill.",
                  ),
                  SizedBox(height: 15),

                  SizedBox(
                    width: 300,
                    child: Text(
                      "Confidence: High",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w200,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _vendorcard(String text1, String text2) {
    return Container(
      width: 300,
      height: 150,
      decoration: BoxDecoration(
        color: colorred,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Card(
        color: colorred,

        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                child: Center(
                  child: Text(
                    text1,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.only(left: 15.0),
                child: Text(
                  text2,
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _textB(String text, Widget targetpage) {
    bool isSelected = selectedButton == text;
    return TextButton(
      onPressed: () {
        setState(() {});

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => targetpage),
        );
      },
      child: Text(
        text,
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.w900,
          color: Colors.white,
          decoration: isSelected
              ? TextDecoration.underline
              : TextDecoration.none,
          decorationColor: Colors.white,
          decorationThickness: 2,
        ),
      ),
    );
  }

  Widget _drawer() {
    return Drawer(
      backgroundColor: colorred,

      child: ListView(
        children: [
          SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 200,
                  height: 200,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: Image.asset(
                    "assets/images/chicken.png",
                    // fit: BoxFit.cover,
                  ),
                ),

                SizedBox(height: 20),
                Text(
                  "XXXXXXXXXXX",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20),
                Text(
                  "Ceo",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 50),

                _textB("Vendor dashboard", Vendor()),
                SizedBox(height: 30),
                _textB("Inventory Management", Inventory()),
                SizedBox(height: 30),
                _textB("Kitchen Display", Kitchendisplay()),
                SizedBox(height: 30),
                _textB("Kitchen dashboard", Kitchendashboard()),
                SizedBox(height: 30),
                _textB("Reports", Vendor()),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.logout, size: 28),
                    SizedBox(width: 15),
                    _textB("Log out", Vendor()),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget mytext(String text) {
    return SizedBox(
      width: 300,
      child: Text(
        text,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w300),
      ),
    );
  }

  Widget button() {
    return InkWell(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          color: colorred,
          borderRadius: BorderRadius.circular(16),
        ),
        width: 200,
        height: 50,
        child: Center(
          child: Text(
            "Suggested Action",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
