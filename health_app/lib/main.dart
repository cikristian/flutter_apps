import 'package:flutter/material.dart';
import 'home_page.dart';
import 'bmi_calculator.dart';
import 'appointment_page.dart';

void main() {
  runApp(HealthApp());
}

class HealthApp extends StatelessWidget {
  const HealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Health App',
      theme: ThemeData(primarySwatch: Colors.teal),
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/bmi': (context) => BMICalculator(),
        '/appointment': (context) => AppointmentPage(),
      },
    );
  }
}
