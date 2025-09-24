import 'package:flutter/material.dart';
import 'counter.dart';

/// [GlobalState] is a [ChangeNotifier] that holds and manages global list of counters. 
///
/// Why global?
/// - So the counters persist and can be accessed from anywhere in the app.
/// - Unlike local state (inside one widget), global state can survive
///   widget rebuilds and is shared across multiple screens.
class GlobalState extends ChangeNotifier {
  final List<CounterItem> _counters = [
    CounterItem(label: 'Counter 1', color: Colors.blue),
    CounterItem(label: 'Counter 2', color: Colors.green),
  ];

  /// Expose counters as a read-only list (cannot be modified directly).
  /// Widgets should use the provided methods (add, increment, update, etc.).
  List<CounterItem> get counters => List.unmodifiable(_counters);

  /// Add a new counter with auto-generated label and color.
  void addCounter() {
    _counters.add(CounterItem(
      label: 'Counter ${_counters.length + 1}',
      color: Colors.primaries[_counters.length % Colors.primaries.length],
    ));
    notifyListeners(); // <- tells the UI to rebuild
  }

  /// Remove a specific counter from the list.
  void removeCounter(CounterItem counter) {
    _counters.remove(counter);
    notifyListeners();
  }

  /// Increment the value of counter.
  void increment(CounterItem counter) {
    final idx = _counters.indexOf(counter);
    if (idx != -1) {
      _counters[idx].value++;
      notifyListeners();
    }
  }

  /// Decrement the value of counter, to prevent negative values.
  void decrement(CounterItem counter) {
    final idx = _counters.indexOf(counter);
    if (idx != -1 && _counters[idx].value > 0) {
      _counters[idx].value--;
      notifyListeners();
    }
  }

  /// Update the label of a counter, renaming "Counter 1" -> "Timer".
  void updateLabel(CounterItem counter, String newLabel) {
    final idx = _counters.indexOf(counter);
    if (idx != -1) {
      _counters[idx].label = newLabel;
      notifyListeners();
    }
  }

  /// Change the color of a counter, useful for visual grouping.
  void updateColor(CounterItem counter, Color newColor) {
    final idx = _counters.indexOf(counter);
    if (idx != -1) {
      _counters[idx].color = newColor;
      notifyListeners();
    }
  }

  /// Reorder counters in the list (drag-and-drop style).
  /// Flutter’s [ReorderableListView] uses this.
  void reorder(int oldIndex, int newIndex) {
    if (oldIndex < 0 || oldIndex >= _counters.length) return;
    if (newIndex < 0 || newIndex > _counters.length) return;

    // Adjust newIndex when moving down the list
    if (newIndex > oldIndex) newIndex -= 1;

    final item = _counters.removeAt(oldIndex);
    _counters.insert(newIndex, item);
    notifyListeners();
  }
}
