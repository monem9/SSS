import 'package:flutter/material.dart';

class SearchAndFilterBar {
  Container searchWidget() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Color(0XFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(Icons.search, color: Color(0XFFABABAB)),
          SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                fillColor: Color(0XFFF5F5F5),
                filled: true,
                hintText: 'Search your product...',
                border: InputBorder.none,
              ),
            ),
          ),
          Icon(Icons.tune, color: Colors.blue),
        ],
      ),
    );
  }
}
