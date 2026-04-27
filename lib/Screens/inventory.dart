// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Screens/kitchendisplay.dart';
import 'package:flutter_application_1/Screens/vendor.dart';

const Color colorred = Color.fromARGB(255, 147, 24, 24);

void main() {
  runApp(MaterialApp(home: Inventory()));
}

class Inventory extends StatefulWidget {
  const Inventory({super.key});

  @override
  State<Inventory> createState() => _InventoryState();
}

class _InventoryState extends State<Inventory> {
  String selectedButton = "Inventory Management";

  List<Map<String, String>> inventoryItems = [
    {"name": "Caesar Salad", "qty": "Qty : 5"},
    {"name": "Greek Salad", "qty": "Qty : 0"},
  ];

  TextEditingController nameController = TextEditingController();
  TextEditingController qtyController = TextEditingController();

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
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Inventory management",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: inventoryItems.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: _inventorycard(
                      inventoryItems[index]["name"]!,
                      inventoryItems[index]["qty"]!,
                    ),
                  );
                },
              ),
            ),

            _button(context),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _inventorycard(String text1, String text2) {
    return Container(
      width: double.infinity,
      height: 100,
      decoration: BoxDecoration(
        color: colorred,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Card(
        color: colorred,
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                text1,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              Text(text2, style: TextStyle(fontSize: 14, color: Colors.white)),
              Container(
                height: 40,
                width: 90,
                decoration: BoxDecoration(
                  color: Color(0xFFD9D9D9),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Text(
                    text2 == "Qty : 0" ? "sold out" : "active",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: text2 == "Qty : 0" ? Colors.red : Colors.green,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _button(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Center(
        child: InkWell(
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  title: Text("Add New Item"),
                  content: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _myTextField(
                          "Item Name",
                          nameController,
                          TextInputType.text,
                        ),

                        _myTextField(
                          "Price",
                          qtyController,
                          TextInputType.number,
                        ),

                        _myTextField(
                          "Quantity",
                          qtyController,
                          TextInputType.number,
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text("Cancel"),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorred,
                      ),
                      onPressed: () {
                        setState(() {
                          inventoryItems.add({
                            "name": nameController.text,
                            "qty": "Qty : ${qtyController.text}",
                          });
                        });
                        nameController.clear();
                        qtyController.clear();
                        Navigator.pop(context);
                      },
                      child: Text(
                        "Add Now",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
          child: Container(
            width: 230,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              color: colorred,
            ),
            child: Center(
              child: Text(
                "Add new item",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _myTextField(
    String label,
    TextEditingController controller,
    TextInputType type,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 5),
        TextField(
          controller: controller,
          keyboardType: type,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey.shade300,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        SizedBox(height: 15),
      ],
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
}
