import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:widgets/services/user_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void loadUsers() async{
    final userService = UserService();
    final users = await userService.fetchUsers();
    print(users[0].name);
    print(users[0].email);
    print(users.length);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("User directory"),
      ),
      body: Center(
        child: ElevatedButton(
            onPressed: loadUsers,
            child: const Text("Fetch Users")
        ),
      ),
    );
  }
}
