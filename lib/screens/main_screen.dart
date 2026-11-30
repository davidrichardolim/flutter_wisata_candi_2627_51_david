import 'package:flutter/material.dart';
import 'package:flutter_wisata_candi_2627_51/screens/favorite_screen.dart';
import 'package:flutter_wisata_candi_2627_51/screens/home_screen.dart';
import 'package:flutter_wisata_candi_2627_51/screens/profile.screens.dart';
import 'package:flutter_wisata_candi_2627_51/screens/search_screen.dart';

class Mainscreen extends StatefulWidget {
  const Mainscreen({super.key});

  @override
  State<Mainscreen> createState() => _MainscreenState();
}

class _MainscreenState extends State<Mainscreen> {
  //todo 1 deklarasikan variabel
  int _currentIndex = 1;
  final List<Widget> _children = [
    Homescreen(),
    SearchScreen(),
    Favoritescreen(),
    Profilescreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //todo 2 buat properti body berupa widget yang ditampilkan
      body: _children[_currentIndex],
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(canvasColor: Colors.deepPurple[50]),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (value) {
            setState(() {
              _currentIndex = value;
            });
            ;
          },
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, color: Colors.deepPurple),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search, color: Colors.deepPurple),
              label: "Search",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite, color: Colors.deepPurple),
              label: "Favorite",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person, color: Colors.deepPurple),
              label: "Profile",
            ),
          ],
          selectedItemColor: Colors.deepPurple,
          unselectedItemColor: Colors.deepPurple[100],
          showUnselectedLabels: true,
        ),
      ),
      //todo 3 buat properti bottomnavigationbar dengan nilai theme
      //todo 4 buat data dan child dari theme
    );
  }
}
