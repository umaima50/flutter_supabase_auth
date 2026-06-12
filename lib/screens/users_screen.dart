import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {

  final searchController = TextEditingController();

  List<String> users = [];
List<String> filteredUsers = [];

 Future<void> fetchUsers() async {

  final data = await Supabase.instance.client
      .from('users_data')
      .select();

      print(data);

  setState(() {

    users = data
        .map<String>((e) => e['name'].toString())
        .toList();

    filteredUsers = users;
  });
}

  @override
  void initState() {
    super.initState();
    fetchUsers();
    filteredUsers = users;
  }

  @override
void dispose() {
  searchController.dispose();
  super.dispose();
}

  void searchUsers(String value) {

    setState(() {

      filteredUsers = users.where((user) {

        return user
            .toLowerCase()
            .contains(value.toLowerCase());

      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
  backgroundColor: Colors.black,
  centerTitle: true,
  title: const Text(
    "Users",
    style: TextStyle(
      color: Colors.orange,
      fontWeight: FontWeight.bold,
    ),
  ),
),

      body: Padding(

        padding: const EdgeInsets.all(15),

        child: Column(

          children: [

            TextField(
  controller: searchController,
  onChanged: searchUsers,
  style: const TextStyle(color: Colors.white),
  decoration: InputDecoration(
    hintText: "Search User",
    hintStyle: const TextStyle(color: Colors.grey),
    prefixIcon: const Icon(
      Icons.search,
      color: Colors.orange,
    ),
    filled: true,
    fillColor: const Color(0xff1E1E1E),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide.none,
    ),
  ),
),

            const SizedBox(height: 15),

            Expanded(
  child:ListView.builder(
          itemCount: filteredUsers.length,
          itemBuilder: (context, index) {
            return Card(
              color: Colors.grey.shade900,
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.orange,
                  child: Icon(Icons.person),
                ),
                title: Text(filteredUsers[index]),
              ),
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