import 'package:flutter/material.dart';

class Apiexample extends StatefulWidget {
  const Apiexample({super.key});

  @override
  State<Apiexample> createState() => _ApiexampleState();
}

class _ApiexampleState extends State<Apiexample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('API Example'),
      ),
    );
  }
}