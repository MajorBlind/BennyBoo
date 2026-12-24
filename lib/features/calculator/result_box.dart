import 'package:flutter/material.dart';

import '../../app/app_colors.dart';

/// The tinted box that holds a calculator's answer, or a hint.
class ResultBox extends StatelessWidget {
  const ResultBox({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      // Screen readers announce the result when it changes.
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
        decoration: BoxDecoration(
          color: Theme.of(context).extension<AppColors>()!.accentSoft,
          borderRadius: BorderRadius.circular(14),
        ),
        child: child,
      ),
    );
  }
}
