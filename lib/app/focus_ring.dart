import 'package:flutter/material.dart';

/// Draws a 2 px ring, 1 px away from [child], while something in it has focus.
class FocusRing extends StatefulWidget {
  const FocusRing({super.key, required this.radius, required this.child});

  /// The corner radius of [child].
  final double radius;
  final Widget child;

  @override
  State<FocusRing> createState() => _FocusRingState();
}

class _FocusRingState extends State<FocusRing> {
  static const _gap = 1.0;
  static const _thickness = 2.0;
  static const _outset = _gap + _thickness;

  bool _hasFocus = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      // Only watches the child. Tab never stops on the ring itself.
      canRequestFocus: false,
      onFocusChange: (hasFocus) => setState(() => _hasFocus = hasFocus),
      child: Stack(
        // Lets the ring draw outside the child's box.
        clipBehavior: Clip.none,
        children: [
          if (_hasFocus)
            Positioned(
              left: -_outset,
              top: -_outset,
              right: -_outset,
              bottom: -_outset,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary,
                    width: _thickness,
                  ),
                  borderRadius: BorderRadius.circular(widget.radius + _outset),
                ),
              ),
            ),
          // The key keeps the child's state when the ring appears before it.
          KeyedSubtree(key: const ValueKey('child'), child: widget.child),
        ],
      ),
    );
  }
}
