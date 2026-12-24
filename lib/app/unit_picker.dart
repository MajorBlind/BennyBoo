import 'package:flutter/material.dart';

import '../core/volume_unit.dart';
import 'field_label.dart';
import 'focus_ring.dart';

/// A labeled dropdown for choosing a volume unit.
///
/// It doesn't remember the choice. The parent passes [value] in, and gets the
/// user's pick through [onChanged].
class UnitPicker extends StatelessWidget {
  const UnitPicker({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final VolumeUnit value;
  final ValueChanged<VolumeUnit> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final radius = BorderRadius.circular(10);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(label),
        const SizedBox(height: 6),
        FocusRing(
          radius: 10,
          child: Semantics(
            label: label,
            child: Material(
              color: theme.scaffoldBackgroundColor,
              shape: RoundedRectangleBorder(
                borderRadius: radius,
                side: BorderSide(color: colors.outline),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<VolumeUnit>(
                  value: value,
                  items: [
                    for (final unit in VolumeUnit.values)
                      DropdownMenuItem(value: unit, child: Text(unit.label)),
                  ],
                  onChanged: (unit) {
                    if (unit != null) onChanged(unit);
                  },
                  isExpanded: true,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  borderRadius: radius,
                  dropdownColor: colors.surface,
                  iconEnabledColor: colors.primary,
                  // FocusRing shows the focus instead.
                  focusColor: Colors.transparent,
                  style: theme.textTheme.bodyLarge!.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
