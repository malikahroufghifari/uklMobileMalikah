import 'package:flutter/material.dart';
import '../routes.dart';
import '../controllers/user_controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController username = TextEditingController();
  final TextEditingController pass = TextEditingController();

  bool hiddenPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("bookLogin.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                "Ayo Masuk!",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color:  Colors.deepPurpleAccent),
              ),
              const SizedBox(height: 28),

              TextField(
                decoration: const InputDecoration(labelText: "Username"),
                controller: username,
              ),
              const SizedBox(height: 12),

              TextField(
                controller: pass,
                obscureText: hiddenPassword, 
                obscuringCharacter: '*',
                decoration: InputDecoration(
                  labelText: "Password",
                  suffixIcon: IconButton( 
                    icon: Icon(
                      hiddenPassword
                        ? Icons.visibility_off 
                        : Icons.visibility,     
                    ),
                    onPressed: () {
                      setState(() {
                        hiddenPassword = !hiddenPassword; 
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 22),

              // Tombol Login
              GestureDetector(
                onTap: () {
                  final ok = UserController.login(username.text, pass.text);
                  if (ok) {
                    Navigator.pushReplacementNamed(context, Routes.home);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Yahhh, Username atau pasword kamu salah! Apakah kamu sudah punya akun? Daftar dulu yuk!"),
                      ),
                    );
                  }
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    "Login",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Tombol Daftar
              GestureDetector(
                onTap: () => Navigator.pushNamed(context, Routes.daftar),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.deepPurple.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    "Daftar",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
