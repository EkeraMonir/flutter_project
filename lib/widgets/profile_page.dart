import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProfilePage extends StatelessWidget {
   const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;
    final userName = user?.userMetadata?['full_name'] ?? "No Name";

    return Scaffold(
      appBar: AppBar(
        title:  Text("User Info"),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min, // Column height = children height
          children: [
             CircleAvatar(
              radius: 40,
              child: Icon(Icons.person, size: 40),
            ),
             SizedBox(height: 10),
            Text(
              userName,
              style:  TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
             SizedBox(height: 5),
            Text(
              user?.email ?? "No Email",
              style:  TextStyle(fontSize: 16),
                      
            ),
          ],
        ),
      ),
    );
  }
}
