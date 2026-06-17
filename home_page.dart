import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'firebase_db.dart';
import 'student.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  FirebaseDB firebaseDB = FirebaseDB();

  void saveData() async {
    String name = nameController.text;
    String email = emailController.text;

    if (name.isEmpty || email.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please fill all fields')));
      return;
    }

    Student student = Student(name: name, email: email);

    await firebaseDB.addStudent(student);

    nameController.clear();
    emailController.clear();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Data saved successfully')));
  }

  void deleteData(String id) async {
    await firebaseDB.deleteStudent(id);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Data deleted')));
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Firebase App'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(onPressed: saveData, child: const Text('Save Data')),

            const SizedBox(height: 20),

            Expanded(
              child: StreamBuilder<DatabaseEvent>(
                stream: firebaseDB.getStudents(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData ||
                      snapshot.data!.snapshot.value == null) {
                    return const Center(child: Text('No data found'));
                  }

                  Map data = snapshot.data!.snapshot.value as Map;
                  List usersList = data.entries.toList();

                  return ListView.builder(
                    itemCount: usersList.length,
                    itemBuilder: (context, index) {
                      String id = usersList[index].key;
                      Map user = usersList[index].value;

                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.person),
                          title: Text(user['name'].toString()),
                          subtitle: Text(user['email'].toString()),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () {
                              deleteData(id);
                            },
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
