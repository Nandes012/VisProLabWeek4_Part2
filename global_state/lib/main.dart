import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'global_state.dart'; 
import 'counter.dart';     

void main() {
  runApp(GlobalCounterApp());
} 


// This wraps the whole app in a ChangeNotifierProvider so the GlobalState
// can be accessed anywhere in the widget tree.
class GlobalCounterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // GlobalState is created once here and shared across the app.
      create: (_) => GlobalState(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: CounterListScreen(),
      ),
    );
  }
}
// Displays a reorderable list of counters, each represented by CounterTile.
class CounterListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Access global state (listen=true so widget rebuilds when state changes)
    final state = Provider.of<GlobalState>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Global State Counters')),
      body: ReorderableListView(
        onReorder: state.reorder, // Reorder callback from GlobalState
        children: [
          for (int i = 0; i < state.counters.length; i++)
            CounterTile(
              key: ValueKey(state.counters[i]), // Key ensures proper widget identity during reordering
              counter: state.counters[i],
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: state.addCounter, // Add a new counter
        child: const Icon(Icons.add),
      ),
    );
  }
}


// Each counter displayed as a card with controls to edit, colorize, increment, decrement, or delete.
class CounterTile extends StatefulWidget {
  final CounterItem counter;
  const CounterTile({Key? key, required this.counter}) : super(key: key);

  @override
  State<CounterTile> createState() => _CounterTileState();
}

class _CounterTileState extends State<CounterTile>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;   // Controls the scale animation
  late Animation<double> _scaleAnimation; // Grows/shrinks the card briefly when increment/decrement

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(milliseconds: 150));
    _scaleAnimation =
        Tween<double>(begin: 1.0, end: 1.2).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Runs a quick forward + reverse animation
  void _animate() async {
    await _controller.forward();
    await _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    // Access state (listen=false so tile doesn’t rebuild unnecessarily)
    final state = Provider.of<GlobalState>(context, listen: false);
    final counter = widget.counter;

    return ScaleTransition(
      scale: _scaleAnimation, // Apply animation effect
      child: Card(
        key: widget.key,
        color: counter.color.withOpacity(0.2),
        child: ListTile(
          title: Text(
            '${counter.label}: ${counter.value}',
            style: TextStyle(
              color: counter.color,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Edit counter label
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => _editLabel(context, state, counter),
              ),
              // Change counter color
              IconButton(
                icon: const Icon(Icons.color_lens),
                onPressed: () => _pickColor(context, state, counter),
              ),
              // Increment
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  state.increment(counter);
                  _animate();
                },
              ),
              // Decrement
              IconButton(
                icon: const Icon(Icons.remove),
                onPressed: () {
                  state.decrement(counter);
                  _animate();
                },
              ),
              // Delete counter
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => state.removeCounter(counter),
              ),
            ],
          ),
        ),
      ),
    );
  }

  
  void _editLabel(BuildContext context, GlobalState state, CounterItem counter) {
    final controller = TextEditingController(text: counter.label);
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Edit Counter Label'),
        content: TextField(controller: controller),
        actions: [
          TextButton(
            onPressed: () {
              state.updateLabel(counter, controller.text);
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }


  void _pickColor(BuildContext context, GlobalState state, CounterItem counter) {
    final colors = Colors.primaries;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Pick a Color'),
        content: Wrap(
          children: colors
              .map((c) => GestureDetector(
                    onTap: () {
                      state.updateColor(counter, c);
                      Navigator.pop(context);
                    },
                    child: Container(
                      margin: const EdgeInsets.all(4),
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: c,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ))
              .toList(),
        ),
      ),
    );
  }
}
