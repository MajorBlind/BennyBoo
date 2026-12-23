import 'package:flutter/material.dart';

/// Small, muted, all-caps text that names a group or a card.
class CapsLabel extends StatelessWidget {
  const CapsLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      semanticsLabel: text,
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.72, // 0.06 em at 12 px
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}
