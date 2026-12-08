import 'package:material_ui/material_ui.dart';

import '../components/customTextField.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late TextEditingController nameController = TextEditingController();
  late TextEditingController titleController = TextEditingController();
  late TextEditingController bioController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    titleController.dispose();
    bioController.dispose();
    super.dispose();
  }

  void onPress() async {
    if (nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Name is required')),
      );
      return;
    }
    if (titleController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Title is required')),
      );
      return;
    }
    if (bioController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bio is required')),
      );
      return;
    }

    var result = await Navigator.pushNamed(context, '/preview', arguments: {
      'name': nameController.text,
      'title': titleController.text,
      'bio': bioController.text,
    });

    if (result != null) {
      print(result);
    }

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 240, 226, 207),
        ),
        padding: const EdgeInsets.fromLTRB(16, 32, 16, 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Card',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w400,
                fontFamily: 'NotoSans',
              ),
            ),
            Text(
              'Create your profile',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 60),
            CustomTextField(
              label: 'Name',
              hint: 'Enter your name',
              controller: nameController,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'Title',
              hint: 'Enter your title',
              controller: titleController,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              label: 'Bio',
              hint: 'A short introduction about yourself',
              controller: bioController,
              minLines: 6,
              maxLines: 6,
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: onPress,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text('Preview'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/list');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text('To List'),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/future');
                  },
                  child: Text('To Future'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/futureTruly');
                  },
                  child: Text('To Future Truly'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
