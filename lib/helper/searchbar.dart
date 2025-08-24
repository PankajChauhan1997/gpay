import 'package:flutter/material.dart';

Widget Searchbar() {
  return InkWell(
    onTap: () {
      // Navigate or open search page
    },
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: Colors.grey.shade400, // light border like GPay
          width: 1,
        ),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.black54),
          const SizedBox(width: 10),
          Text(
            "Pay by name or number",
            style: TextStyle(color: Colors.black87, fontSize: 16),
          ),
        ],
      ),
    ),
  );
}

Widget MoneyWidget(String image, String title, {bool isCircle = false}) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Container(
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          borderRadius: isCircle
              ? BorderRadius.circular(30)
              : BorderRadius.circular(8),
          color: Color.fromARGB(255, 166, 184, 235),
        ),
        child: Padding(
          padding: const EdgeInsets.all(11.0),
          child: Image.asset(image),
        ),
      ),
      SizedBox(height: 10),
      Text(
        title,
        style: TextStyle(
          fontSize: 12,
          color: Color(0xFF010101),
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
    ],
  );
}
