import 'package:flutter/material.dart';
import '../controllers/user_controller.dart';
import '../widgets/bottomNavbar.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = UserController.currentUser;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),
      appBar: AppBar(
        title: const Text(
          "Profil",
          style: TextStyle(
            color: Colors.deepPurple,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF898AC4),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () => _confirmLogout(context),
          ),
        ],
      ),

      bottomNavigationBar: const CustomNavbar(currentIndex: 2),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // FOTO PROFIL
            Center(
              child: Column(
                children: [
                  Container(
                    width: 110,
                    height: 140,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("malikah.jpg"),
                        fit: BoxFit.cover,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // NAMA
                  Text(
                    UserController.currentUser?.username ?? "Nama",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4C1D95),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // BUTTON EDIT PROFILE
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black87,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text("Edit Profile"),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _rowInfo("Nama Lengkap", user?.nama),
                  _rowInfo("Usia", user?.usia),
                  _rowInfo("Jenis Kelamin", user?.gender),
                  _rowInfo("Telepon", user?.telp),
                  _rowInfo("Email", user?.email),
                  _rowInfo("Alamat", user?.alamat),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // RIWAYAT PINJAM (judul)
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Riwayat Pinjam",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4C1D95),
                ),
              ),
            ),

            const SizedBox(height: 15),

            //GRID BUKU
            if (UserController.riwayatPinjam.isEmpty)
              const Text(
                "Belum ada buku yang dipinjam.",
                style: TextStyle(color: Colors.black54),
              )
            else
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 3,
                crossAxisSpacing: 6,
                mainAxisSpacing: 12,
                childAspectRatio: 0.55,
                physics: const NeverScrollableScrollPhysics(),
                children: UserController.riwayatPinjam.map((p) {
                  return Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          p.poster,
                          width: 90,
                          height: 120,
                          fit: BoxFit.cover,
                          alignment: Alignment.centerLeft,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        p.judul,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 13),
                      ),
                    ],
                  );
                }).toList(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _rowInfo(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ),
          Expanded(child: Text(value ?? "-", style: TextStyle(fontSize: 15))),
        ],
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text("Konfirmasi"),
          content: const Text("Yakin ingin logout?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx), // batal
              child: const Text("Batal"),
            ),
            TextButton(
              onPressed: () {
                UserController.logout(); // kosongkan user
                Navigator.pop(ctx); // tutup popup
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/login",
                  (route) => false, // hapus semua page
                );
              },
              child: const Text("Yakin", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}
