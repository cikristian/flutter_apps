import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple Calculator',
      theme: ThemeData(primarySwatch: Colors.lightGreen),
      home: const CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  const CalculatorHome({super.key});

  @override
  State<CalculatorHome> createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> {
  final TextEditingController _num1Controller = TextEditingController();
  final TextEditingController _num2Controller = TextEditingController();
  final TextEditingController _num3Controller = TextEditingController();
  double? _result;
  String _operation = '';

  void _calculate(String op) {
    double num1 = double.tryParse(_num1Controller.text) ?? 0;
    double num2 = double.tryParse(_num2Controller.text) ?? 0;
    double num3 = double.tryParse(_num3Controller.text) ?? 0;

    setState(() {
      _operation = op;
      if (op == '+') {
        _result = num1 + num2 + num3;
      } else if (op == '-') {
        _result = num1 - num2 - num3;
      } else if (op == '*') {
        _result = num1 * num2 * num3;
      } else if (op == '/') {
        if (num2 != 0) {
          _result = num1 / num2 / num3;
        } else {
          _result = null; // avoid division by zero
        }
      } else {
        _result = null;
      }
    });
  }

  void _clear() {
    _num1Controller.clear();
    _num2Controller.clear();
    _num3Controller.clear();
    setState(() {
      _result = null;
      _operation = '';
    });
  }

  // 👇 This function navigates to another page
  void _goToSecondPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SecondPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade100,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Column(
                  children: [
                    Text(
                      'Simple Calculator',
                      style: TextStyle(
                        color: Colors.lightGreen,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Created by: Gisele Ishimwe, Rwibutso Christian, Kwezi James 💙',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Inputs
              TextField(
                controller: _num1Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Enter first number',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _num2Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Enter second number',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _num3Controller,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Enter Third number',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 25),

              // Buttons
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _buildCalcButton('+'),
                  _buildCalcButton('-'),
                  _buildCalcButton('*'),
                  _buildCalcButton('/'),
                  _buildClearButton(),
                  _buildEqualButton(),
                  _buildNextPageButton(), // 👈 added navigation button
                ],
              ),

              const SizedBox(height: 40),

              // Result
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.lightGreenAccent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Text(
                  _result == null
                      ? 'Result will appear here'
                      : 'Result ($_operation): $_result',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper buttons
  Widget _buildCalcButton(String symbol) {
    return ElevatedButton(
      onPressed: () => _calculate(symbol),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.brown,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(
        symbol,
        style: const TextStyle(fontSize: 22, color: Colors.white),
      ),
    );
  }

  Widget _buildEqualButton() {
    return ElevatedButton(
      onPressed: () {}, // can add future logic here
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.pink,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: const Text(
        'Equal',
        style: TextStyle(fontSize: 18, color: Colors.orange),
      ),
    );
  }

  Widget _buildClearButton() {
    return ElevatedButton(
      onPressed: _clear,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.pink,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: const Text(
        'Clear',
        style: TextStyle(fontSize: 18, color: Colors.orange),
      ),
    );
  }

  // 👇 New button to go to another page
  Widget _buildNextPageButton() {
    return ElevatedButton(
      onPressed: _goToSecondPage,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.green,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: const Text(
        'Next Page →',
        style: TextStyle(fontSize: 18, color: Colors.white),
      ),
    );
  }
}

// 👇 This is the new second page
class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightGreen.shade100,
      appBar: AppBar(
        backgroundColor: Colors.lightGreen,
        title: const Text('Second Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to the second page!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('← Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
