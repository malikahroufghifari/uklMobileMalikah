import 'package:flutter/material.dart';
import '../routes.dart';

class CustomNavbar extends StatelessWidget {
  final int currentIndex;
  const CustomNavbar({super.key, this.currentIndex = 0});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      backgroundColor: Colors.deepPurple.shade50,
      selectedItemColor: Colors.deepPurple,
      onTap: (i) {
        switch (i) {
          case 0:
            Navigator.pushReplacementNamed(context, Routes.home);
            break;
          case 1:
            Navigator.pushReplacementNamed(context, Routes.timeline);
            break;
          case 2:
            Navigator.pushReplacementNamed(context, Routes.profile);
            break;
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "Beranda"),
        BottomNavigationBarItem(icon: Icon(Icons.library_books), label: "Linimasa"),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
      ],
    );
  }
}
