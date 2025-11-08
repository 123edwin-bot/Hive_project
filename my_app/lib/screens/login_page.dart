import 'package:flutter/material.dart';
import '../utils/shared_prefs.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final unameCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  String? error;

  void login() async {
    // Simple checking (no password hash for demo)
    if (unameCtrl.text.isNotEmpty && passCtrl.text.isNotEmpty) {
      // Save login in shared prefs
      await SharedPrefs.setLoggedIn(true);
      await SharedPrefs.setUser(unameCtrl.text);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomePage()),
      );
    } else {
      setState(() => error = 'Enter valid username & password');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: unameCtrl,
                decoration: InputDecoration(hintText: 'Username'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: passCtrl,
                decoration: InputDecoration(hintText: 'Password'),
                obscureText: true,
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: login, child: Text('Login')),
              if (error != null)
                Text(error!, style: TextStyle(color: Colors.red)),
            ],
          ),
        ),
      ),
    );
  }
}
