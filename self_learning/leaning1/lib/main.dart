import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
  home: Scaffold(
    appBar: AppBar(
      title: Text('Hello Christian'),
      centerTitle: true,
    ),
    body: Center(
      child: Text('Hello World, this is my first project in Flutter'),
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: () {
        
      },
      child: Text('Click'),
    ),
  ),
));
