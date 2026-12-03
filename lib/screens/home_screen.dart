
import 'package:flutter/material.dart';

import '../services/user_service.dart';
import '../models/user.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final userService = UserService();

  late Future<List<User>> usersFuture;

  void refreshUsers(){
    setState(() {
      usersFuture = userService.fetchUsers();
    });
  }

  @override
  void initState() {
    super.initState();

    usersFuture = userService.fetchUsers();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("User Directory"),
        actions: [
          IconButton(onPressed: refreshUsers,
              icon: Icon(Icons.refresh)
          )
        ],
      ),

      body: FutureBuilder<List<User>>(
        future: usersFuture,

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text("Unable to connect to the server, \n Please check your internet connection and try again"),
            );
          }

          if (snapshot.hasData) {
            final users = snapshot.data!;

            return ListView.builder(
              itemCount: users.length,

              itemBuilder: (context, index) {
                final user = users[index];

                return ListTile(
                  leading: CircleAvatar(
                    child: Text(user.name[0]),
                  ),
                  title: Text(user.name),
                  subtitle: Text(user.email),
                );
              },
            );
          }

          return const Center(
            child: Text('No users found'),
          );
        },
      ),
    );
  }
}
