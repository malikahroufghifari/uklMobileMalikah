import 'package:flutter/material.dart';
import '../controllers/user_controller.dart';

class DaftarPage extends StatefulWidget {
  const DaftarPage({super.key});

  @override
  State<DaftarPage> createState() => _DaftarPageState();
}

class _DaftarPageState extends State<DaftarPage> {
  final TextEditingController username = TextEditingController();
  final TextEditingController pass = TextEditingController();
  final TextEditingController nama = TextEditingController();
  final TextEditingController usia = TextEditingController();
  final TextEditingController gender = TextEditingController();
  final TextEditingController telp = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController alamat = TextEditingController();
  final TextEditingController kelas = TextEditingController();

  bool hiddenPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),
      appBar: AppBar(
        title: const Text(
          "Daftar",
          style: TextStyle(
            color: Colors.deepPurple,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF898AC4),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _input("Username(Wajib diisi)", username),
            const SizedBox(height: 10),

            _input("Password(Wajib diisi)", pass, obscure: true),
            const SizedBox(height: 10),

            _input("Nama Lengkap(Wajib diisi)", nama),
            const SizedBox(height: 10),

            _input("Usia", usia),
            const SizedBox(height: 10),

            _input("Jenis Kelamin", gender),
            const SizedBox(height: 10),

            _input("Telepon", telp),
            const SizedBox(height: 10),

            _input("Email", email),
            const SizedBox(height: 10),

            _input("Alamat", alamat),
            const SizedBox(height: 10),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4C1D95),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                if (username.text.isEmpty ||
                    pass.text.isEmpty ||
                    nama.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Username, password & nama wajib diisi!"),
                    ),
                  );
                  return;
                }

                UserController.register(
                  username.text,
                  pass.text,
                  nama: nama.text,
                  usia: usia.text,
                  gender: gender.text,
                  telp: telp.text,
                  email: email.text,
                  alamat: alamat.text,
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Pendaftaran Berhasil!")),
                );

                Navigator.pushReplacementNamed(context, "/login");
              },
              child: const Text("Daftar", style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _input(String label, TextEditingController c, {bool obscure = false}) {
    return TextField(
      controller: c,
      obscureText: obscure ? hiddenPassword : false, // ini kuncinya!
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: obscure
            ? IconButton(
                icon: Icon(
                  hiddenPassword ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    hiddenPassword = !hiddenPassword;
                  });
                },
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
