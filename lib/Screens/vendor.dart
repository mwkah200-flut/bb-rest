// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, sort_child_properties_last, avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Screens/inventory.dart';
import 'package:flutter_application_1/Screens/kitchendashboard.dart';
import 'package:flutter_application_1/Screens/kitchendisplay.dart';

const Color colorred = Color.fromARGB(255, 147, 24, 24);

void main() {
  runApp(Vendor());
}

class Vendor extends StatefulWidget {
  const Vendor({super.key});
  @override
  State<Vendor> createState() => _VendorState();
}

class _VendorState extends State<Vendor> {
  String selectedButton = "Vendor dashboard";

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
                    "Vendor dashboard",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 30),
                  _vendorcard("Total Orders Today", "150"),
                  SizedBox(height: 30),
                  _vendorcard("Revenue", "\$ 4813"),
                  SizedBox(height: 30),
                  _vendorcard("Food Save", "64 KG"),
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
      width: 350,
      height: 200,
      decoration: BoxDecoration(
        color: colorred,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.8),
            spreadRadius: 1,
            blurRadius: 10,
            offset: Offset(10, 10),
          ),
        ],
      ),
      child: Card(
        color: colorred,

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
            SizedBox(height: 50),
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
}
