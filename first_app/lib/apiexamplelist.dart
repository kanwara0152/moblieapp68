import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Assignmentweek5 extends StatefulWidget {
  const Assignmentweek5({super.key});

  @override
  State<Assignmentweek5> createState() => _Assignmentweek5State();
}

class _Assignmentweek5State extends State<Assignmentweek5> {
  Future<void> fetchData() async {
    try {
      var response = await http.get(
        Uri.parse('http://localhost:3000/products'),
      );
      if (response.statusCode == 200) {
        List<dynamic> jsonList = jsonDecode(response.body);
        //code somthing...
      } else {
        throw Exception("Failed to load products");
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> createProduct() async {
    try {
      var response = await http.post(
        Uri.parse("http://localhost:3000/products"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": "iPhone 5s",
          "description": "Apple smartphone",
          "price": 21999.00,
        }),
      );
      if (response.statusCode == 201) {
        //code somthing...
      } else {
        throw Exception("Failed to load products");
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> updateProduct({dynamic idUpdate = "44b7"}) async {
    try {
      var response = await http.put(
        Uri.parse("http://localhost:3000/products/$idUpdate"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "name": "iPhone 5 plus",
          "description": "Apple smartphone",
          "price": 34900.00,
        }),
      );
      if (response.statusCode == 200) {
        //code somthing...
      } else {
        throw Exception("Failed to load products");
      }
    } catch (e) {
      print(e);
    }
  }

  Future<void> deleteProduct({dynamic idDelete = "44b7"}) async {
    try {
      var response = await http.delete(
        Uri.parse("http://localhost:3000/products/$idDelete"),
      );
      if (response.statusCode == 200) {
        //code somthing...
      } else {
        throw Exception("Failed to delete products");
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('API Example')),
      body: Center(
        child: Row(
          children: [
            ElevatedButton(onPressed: () {}, child: Text('GET')),
            ElevatedButton(onPressed: () {}, child: Text('POST')),
            ElevatedButton(onPressed: () {}, child: Text('PUT')),
            ElevatedButton(onPressed: () {}, child: Text('DELETE')),
          ],
        ),
      ),
    );
  }
}