import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const  Text(
            'Hello ErCha! Welcome to my app!',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.orange,
            ),
          ),
          const Text(
            'Good to see you here!',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            )
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(Icons.home, size: 40, color: Colors.blue,),
              SizedBox(width: 10,),
              Icon(Icons.settings, size: 40, color: Colors.red,),
              SizedBox(width: 10,),
              Icon(Icons.email, size: 40, color: Colors.yellow,),
            ]
          ),
          Stack(
            children: [
              Container(
                width: 100,
                height: 100,
                color: Colors.red,
              ),
              Container(
                width: 50,
                height: 50,
                color: Colors.blue,
              ),
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  width: 25,
                  height: 25,
                  color: Colors.green,
                ),
              )
            ]
          )
        ],
      ),
      appBar: AppBar(title: const Text('Home Page')),
    );
  }
}
