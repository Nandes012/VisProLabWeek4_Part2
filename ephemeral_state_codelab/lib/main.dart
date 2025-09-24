import 'package:flutter/material.dart';

void main() => runApp(MyLocalCounterApp());

class MyLocalCounterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Local State Counter',
      home: Scaffold(
        appBar: AppBar(title: Text('Local State Counter')),
        body: CounterWidget(),
      ),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  void _decrement() {
    setState(() {
      if (_counter > 0) _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Counter Value: $_counter', style: TextStyle(fontSize: 22)),
          SizedBox(height: 12),
          ElevatedButton(onPressed: _increment, child: Text('Increment')),
          ElevatedButton(onPressed: _decrement, child: Text('Decrement')),
        ],
      ),
    );
  }
}
