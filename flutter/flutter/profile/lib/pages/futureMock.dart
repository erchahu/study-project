import 'package:material_ui/material_ui.dart';

class FuturePage extends StatefulWidget {
  @override
  State<FuturePage> createState() => _FuturePageState();
}

class _FuturePageState extends State<FuturePage> {

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    print('initState');
    Future.delayed(Duration(seconds: 2), () {
      if (!mounted) return;
      print('2 seconds later');
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    print('dispose');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Future Page'),
      ),
      body: isLoading ? Center(child: CircularProgressIndicator()) : Center(child: Text('Future Page')),
    );
  }
}