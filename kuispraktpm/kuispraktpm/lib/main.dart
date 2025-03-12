// ignore_for_file: unused_import, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:kuispraktpm/pages/login.dart';
import 'package:kuispraktpm/pages/detail.dart';
import 'package:kuispraktpm/pages/produklist.dart';
import 'package:kuispraktpm/main.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Belanja',
      home: MyApp(),
    );
  }
}
