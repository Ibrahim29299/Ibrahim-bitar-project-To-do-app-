import 'package:flutter/material.dart';

import 'package:todoapp/screen/src.dart';

void main() {
  runApp(MyWidget());
}

class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ToDo App',
      debugShowCheckedModeBanner: false,
      home: TodoPage(),
    );
  }
}
