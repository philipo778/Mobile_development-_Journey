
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
          IconButton(onPressed: testCreateUser,
              icon: Icon(Icons.add)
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.wifi_off,
                    size: 50,
                  ),
                  const SizedBox(height: 16),
                const Text(
                  'Unable to load users',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                  const SizedBox(height: 8),
                  const Text(
                    'Please check our internet connection and try again. ',
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                      onPressed: refreshUsers,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                  )
                ],
              ),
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

  void testCreateUser() async {
    try{
      final newUser = await userService.createUser(
          name: 'john doe',
          username: 'john@',
          email: 'johndoe@gmail.com'
      );
      print('Created User ${newUser.name}');
      print('User ID: ${newUser.id}');
    }
    catch (error){
      print(error);
  }
  }
}
