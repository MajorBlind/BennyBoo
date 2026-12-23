import 'package:flutter/material.dart';

import '../../app/app_colors.dart';
import '../../app/caps_label.dart';
import '../../app/number_field.dart';
import 'water_change.dart';

/// Works out how much water to replace from the text in the two fields.
class WaterChangeCard extends StatelessWidget {
  const WaterChangeCard({
    super.key,
    required this.tankController,
    required this.percentController,
  });

  final TextEditingController tankController;
  final TextEditingController percentController;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    // Null when a field is empty or isn't a number.
    final tankGallons = double.tryParse(tankController.text);
    final percent = double.tryParse(percentController.text);

    final gallons = tankGallons == null || percent == null
        ? null
        : calculateGallonsToReplace(tankGallons: tankGallons, percent: percent);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.outline),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const CapsLabel('Water change'),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: NumberField(
                  label: 'Water in tank (gal)',
                  controller: tankController,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: NumberField(
                  label: 'Change (%)',
                  controller: percentController,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _Result(gallons),
        ],
      ),
    );
  }
}

/// Shows the gallons to replace, or a hint when there is no valid answer.
class _Result extends StatelessWidget {
  const _Result(this.gallons);

  final double? gallons;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // A local copy, so Dart can tell it isn't null after the check below.
    final gallons = this.gallons;

    return Semantics(
      // Screen readers announce the result when it changes.
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        decoration: BoxDecoration(
          color: theme.extension<AppColors>()!.accentSoft,
          borderRadius: BorderRadius.circular(14),
        ),
        child: gallons == null
            ? const Text(
                'Enter tank volume and a percentage from 0 to 100.',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CapsLabel('Replace'),
                  const SizedBox(height: 6),
                  Text(
                    '${gallons.toStringAsFixed(2)} gal',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'About ${gallonsToLiters(gallons).toStringAsFixed(2)} L',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
