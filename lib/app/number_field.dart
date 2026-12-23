import 'package:flutter/material.dart';

import 'focus_ring.dart';

/// A labeled text field for typing a number.
class NumberField extends StatelessWidget {
  const NumberField({super.key, required this.label, required this.controller});

  final String label;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: colors.outline),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Screen readers get the label from the Semantics widget below.
        ExcludeSemantics(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
        const SizedBox(height: 6),
        FocusRing(
          radius: 10,
          child: Semantics(
            label: label,
            child: TextField(
              controller: controller,
              // Shows a number pad on phones. Desktop ignores it.
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
              decoration: InputDecoration(
                filled: true,
                fillColor: theme.scaffoldBackgroundColor,
                constraints: const BoxConstraints(minHeight: 44),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                enabledBorder: border,
                // Same border when focused, because FocusRing shows the focus.
                focusedBorder: border,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
