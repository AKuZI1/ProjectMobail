import 'package:eclipse_app/bottom/bottom_favorite.dart';
import 'package:eclipse_app/bottom/bottom_home.dart';
import 'package:eclipse_app/bottom/bottom_profile.dart';
import 'package:eclipse_app/bottom/bottom_search.dart';
import 'package:eclipse_app/database/authorize.dart';
import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;
  AuthService authService = AuthService();
  final screens = [
    BottomHomePage(),
    BottomSearchPage(),
    BottomFavoritePage(),
    BottomProfilePage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens.elementAt(index),
      bottomNavigationBar: SalomonBottomBar(
        selectedItemColor: Colors.deepPurple,
        onTap: (p0) {
          setState(() {
            index = p0;
          });
        },
        currentIndex: index,
        items: [
          SalomonBottomBarItem(icon: Icon(Icons.home), title: Text('Home')),
          SalomonBottomBarItem(icon: Icon(Icons.search), title: Text('Search')),
          SalomonBottomBarItem(
            icon: Icon(Icons.favorite),
            title: Text('Favorite'),
          ),
          SalomonBottomBarItem(
            icon: Icon(Icons.person),
            title: Text('Profile'),
          ),
        ],
      ),
    );
  }
}
