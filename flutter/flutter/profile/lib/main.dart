import 'package:material_ui/material_ui.dart';

import 'pages/inputProfile.dart';
import 'pages/previewProfile.dart';
import 'pages/listPage.dart';
import 'pages/futureMock.dart';
import 'pages/futureTruly.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepOrange)),
      home: const HomePage(),
      routes: {
        '/preview': (context) {
          var args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
          return PreviewProfile(
            name: args['name'] as String,
            title: args['title'] as String,
            bio: args['bio'] as String,
          );
        },
        '/list': (context) {
          return ListPage();
        },
        '/future': (context) {
          return FuturePage();
        },
        '/futureTruly': (context) {
          return FutureTrulyPage();
        },
      },
    );
  }
}
