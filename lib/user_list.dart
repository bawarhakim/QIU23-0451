import 'package:flutter/material.dart';
import 'detail.dart';

class UserListPage extends StatelessWidget {
  final List<Map<String, String>> users;

  const UserListPage({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User List'),
      ),
      body: users.isEmpty
          ? const Center(
              child: Text('No Users Found'),
            )
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(users[index]['name']!),
                    subtitle: Text(
                      'Age: ${users[index]['age']}',
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(
                            name: users[index]['name']!,
                            age: users[index]['age']!,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}