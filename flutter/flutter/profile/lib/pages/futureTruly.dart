import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'dart:convert';

class FutureTrulyPage extends StatefulWidget {
  @override
  State<FutureTrulyPage> createState() => _FutureTrulyPageState();
}
  
class _FutureTrulyPageState extends State<FutureTrulyPage> {

  dynamic posts = [];

  @override
  void initState() {
    super.initState();

    http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts')).then((response) {
      if (!mounted) return;
      if (response.statusCode == 200) {
        setState(() {
          posts = jsonDecode(response.body) as dynamic;
          print(posts);
        });
      } else {
        print('Failed to load posts');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Future Truly Page'),
      ),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(posts[index]['title']),
          );
        },
      ),
    );
  }
}