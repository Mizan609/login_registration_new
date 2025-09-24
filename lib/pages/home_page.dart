import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'front_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Page"),
      ),
      body: Center(
        child: ElevatedButton(
          child: const Text("Logout"),
          onPressed: () async {
            // Clear login state
            SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.setBool('isLoggedIn', false);

            // Navigate back to FrontPage
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const FrontPage()),
            );
          },
        ),
      ),
    );
  }
}
