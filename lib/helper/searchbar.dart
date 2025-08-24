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
  final bool isNetwork = image.startsWith("http");
  return Column(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Container(
        height: 50,
        width: 50,
        decoration: BoxDecoration(
          borderRadius: isCircle
              ? BorderRadius.circular(10)
              : BorderRadius.circular(8),
          color: Color.fromARGB(255, 166, 184, 235),
        ),
        child: ClipRRect(
          borderRadius: isCircle
              ? BorderRadius.circular(60)
              : BorderRadius.circular(8),

          child: isNetwork
              ? Image.network(
                  image,
                  fit: BoxFit.fill,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Text(
                        title.isNotEmpty ? title[0] : "?",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    );
                  },
                )
              : Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Image.asset(
                    image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Text(
                          title.isNotEmpty ? title[0] : "?",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      );
                    },
                  ),
                ),
        ),
      ),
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
