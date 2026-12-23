import 'package:flutter/material.dart';

import '../../app/number_field.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final _tankController = TextEditingController();
  final _percentController = TextEditingController();

  @override
  void dispose() {
    _tankController.dispose();
    _percentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Calculator',
            style: TextStyle(fontSize: 34, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 24),
          NumberField(
            label: 'Water in tank (gal)',
            controller: _tankController,
          ),
          const SizedBox(height: 16),
          NumberField(label: 'Change (%)', controller: _percentController),
        ],
      ),
    );
  }
}
