import 'package:flutter/material.dart';

import 'water_change_card.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final _tankController = TextEditingController();
  final _percentController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tankController.addListener(_rebuild);
    _percentController.addListener(_rebuild);
  }

  /// The controllers already hold the new text, so there is nothing to set.
  void _rebuild() => setState(() {});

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
            'Water calculators',
            style: TextStyle(fontSize: 34, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 24),
          WaterChangeCard(
            tankController: _tankController,
            percentController: _percentController,
          ),
        ],
      ),
    );
  }
}
