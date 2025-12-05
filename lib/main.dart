import 'package:flutter/material.dart';
import 'package:project/About.dart';
import 'package:project/LoginPage.dart';
import 'package:project/MobileProducts.dart';

import 'ElectronicProducts.dart';
import 'EmployeePage.dart';
import 'package:project/employeePage2.dart';
import 'IndexPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/IndexPage',
      routes: {
        '/IndexPage': (context) => const IndexPage(),
        '/LoginPage': (context) => const LoginPage(),
        '/EmployeePage': (context) => const EmployeePage(),
        '/employeePage2':(context) => const employeePage2(),
        '/About': (context) => const About(),
        '/MobileProducts': (context) => const MobileProducts(),
        '/ElectronicProducts':(context) => const ElectronicProducts(),

      },

    );
  }
}

