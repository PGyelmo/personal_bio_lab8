import 'package:flutter/material.dart';

import '../services/firebase_service.dart';

class BioScreen extends StatefulWidget {
  final String userId;

  const BioScreen({super.key, required this.userId});

  @override
  State<BioScreen> createState() => _BioScreenState();
}

class _BioScreenState extends State<BioScreen> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final bioController = TextEditingController();

  final FirebaseService service = FirebaseService();

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> saveUser() async {
    await service.saveUserData(widget.userId, {
      'name': nameController.text,
      'age': ageController.text,
      'bio': bioController.text,
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Data Saved")));
  }

  Future<void> loadUser() async {
    final data = await service.getUserData(widget.userId);

    if (data != null) {
      setState(() {
        nameController.text = data['name'] ?? '';
        ageController.text = data['age'] ?? '';
        bioController.text = data['bio'] ?? '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Bio")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Name"),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: ageController,
              decoration: const InputDecoration(labelText: "Age"),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: bioController,
              decoration: const InputDecoration(labelText: "Bio"),
              maxLines: 4,
            ),

            const SizedBox(height: 20),

            ElevatedButton(onPressed: saveUser, child: const Text("Save")),
          ],
        ),
      ),
    );
  }
}
