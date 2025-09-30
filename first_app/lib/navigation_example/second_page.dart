import 'package:first_app/navigation_example/second_page.dart';
import 'package:flutter/material.dart';

class SecondPage extends StatelessWidget {
  
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('First Page'),
        backgroundColor: Colors.amber,

      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [ElevatedButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text('Second Page>'))

          ],
        ),
      ),
    );
  }
}