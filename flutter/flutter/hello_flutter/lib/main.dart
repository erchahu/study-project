import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: NamePage());
  }
}

class NamePage extends StatefulWidget {
  const NamePage({super.key});

  @override
  State<NamePage> createState() => _NameState();
}

class _NameState extends State<NamePage> {
  static const String university = 'University of Nairobi';
  final TextEditingController nameController = TextEditingController();
  final TextEditingController universityController = TextEditingController(
    text: university,
  );

  String nameMessage = '';

  void onPressedConfirmName() {
    setState(() {
      final String name = nameController.text;
      nameMessage = name.isEmpty ? 'Name is required' : 'Name is $name';
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    universityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                labelText: 'Name',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: universityController,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                labelText: 'University',
              ),
              onChanged: (value) => setState(() {}),
            ),
            // ElevatedButton(
            //   onPressed: () => setState(() => nameController.text = ''),
            //   child: const Text('Confirm name'),
            // ),
            ElevatedButton(
              onPressed: onPressedConfirmName,
              child: Text('Confirm Name'),
            ),
            Text(nameMessage),
            ElevatedButton(
              onPressed: () {
                nameController.clear();
                // setState(() {
                universityController.text = university;
                // });
              },
              child: const Text('Reset'),
            ),
            Text('University: ${universityController.text}'),
          ],
        ),
      ),
    );
  }
}
