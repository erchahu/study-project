import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: CounterPage());
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterState();
}

class _CounterState extends State<CounterPage> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Counter: $counter'),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              FloatingActionButton(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                backgroundColor: Colors.orange,
                onPressed: () => setState(() => counter++),
                child: const Icon(Icons.add),
              ),
              SizedBox(width: 10),
              FloatingActionButton(
                backgroundColor: Colors.red,
                onPressed: () => setState(() => counter--),
                child: const Icon(Icons.remove),
              ),
              SizedBox(width: 10),
              ElevatedButton(
                onPressed: () => setState(() => counter = 0),
                child: const Text('Reset'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
