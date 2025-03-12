import 'package:flutter/material.dart'; 
import 'package:kuispraktpm/pages/login.dart';
import 'package:kuispraktpm/pages/detail.dart';
import 'package:kuispraktpm/pages/produklist.dart';
import 'package:kuispraktpm/main.dart';

class LoginPage extends StatelessWidget { 
  final TextEditingController usernameController = TextEditingController(); 
  final TextEditingController passwordController = TextEditingController();

  LoginPage({superkey}); 
 
  void login(BuildContext context) { 
    String username = usernameController.text; 
    String password = passwordController.text; 
 
    if (username == '010' && password == '1001') { 
      Navigator.pushReplacement( 
        context, 
        MaterialPageRoute(builder: (context) => ProductListPage()), 
      ); 
    } else { 

      ScaffoldMessenger.of(context).showSnackBar( 
        const SnackBar(content: Text('Username atau password salah')), 
      ); 
    } 
  } 
 
  @override 
  Widget build(BuildContext context) { 
    return Scaffold( 
      appBar: AppBar(title: const Text('Halaman Login')), 
      body: Padding( 
        padding: const EdgeInsets.all(16.0), 
        child: Column( 
          children: [ 
            TextField( 
              controller: usernameController, 
              decoration: const InputDecoration(labelText: 'Username'), 
            ), 
            TextField(
              controller: passwordController,
              decoration: InputDecoration(labelText: Password),
              obscureText: true,
            ),
            ElevatedButton(
              onPressed: ()=> login(context),
              child: const Text('Login'),
              ),
          ],
        ),
      ),
    ),
  },
}
