// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Screens/inventory.dart' show Inventory;
import 'package:flutter_application_1/Screens/vendor.dart';

const Color colorred = Color.fromARGB(255, 147, 24, 24);

void main() {
  runApp(MaterialApp(home: Kitchendisplay()));
}

class Kitchendisplay extends StatefulWidget {
  const Kitchendisplay({super.key});

  @override
  State<Kitchendisplay> createState() => _KitchendisplayState();
}

class _KitchendisplayState extends State<Kitchendisplay> {
  String selectedButton = "Kitchen Display";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.black, size: 30),
      ),
      drawer: _drawer(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "Kitchen display",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 40),
            _bigcard("New"),
            SizedBox(height: 25),
            Divider(),
            SizedBox(height: 25),

            _bigcard("Preparing"),
            SizedBox(height: 25),
            Divider(),
            SizedBox(height: 25),

            _bigcard("ٌReady for pickup"),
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
                _textB("Kitchen dashboard", Kitchendisplay()),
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

  Widget _Card(String text1, String text2, String text3, String text4) {
    return Container(
      height: 260,
      width: 350,
      decoration: BoxDecoration(
        border: Border.all(width: 2, color: colorred),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  text1,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                ),
                Container(
                  width: 80,
                  height: 40,
                  decoration: BoxDecoration(
                    color: colorred,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Center(
                    child: Text(
                      "New",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Text(
              text2,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w300),
            ),
            SizedBox(height: 30),
            Text(
              text3,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w300),
            ),
            SizedBox(height: 30),
            Text(
              text4,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bigcard(String title) {
    return Container(
      height: 720,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(width: 2, color: colorred),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          SizedBox(height: 30),

          Text(
            title,
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 30),

          _Card(
            "#1024",
            "Chicken Bowl x2",
            "Caesar Salad x1",
            "Received 2 min ago",
          ),
          SizedBox(height: 40),
          _Card("#1025", "Veggie Pasta x1", "Juice x2", "Received 5 min ago"),
        ],
      ),
    );
  }
}
