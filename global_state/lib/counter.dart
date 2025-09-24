import 'package:flutter/material.dart';

/// A simple model class that represents an individual counter.
///
/// Each counter has:
/// - a [value] (the number itself, starting at 0)
/// - a [label] (a human-readable name, e.g., "Counter 1")
/// - a [color] (to visually distinguish between counters)
class CounterItem {
  int value;
  String label;
  Color color;

  CounterItem({
    this.value = 0,
    this.label = 'Counter',
    Color? color,
  }) : color = color ??
            // Randomly pick a color from Flutter's Material color set.
            Colors.primaries[
                DateTime.now().millisecond % Colors.primaries.length];
}
