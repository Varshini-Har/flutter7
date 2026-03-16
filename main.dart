import 'package:flutter/material.dart';
import 'widgets/custom_appbar.dart';
import 'widgets/custom_drawer.dart';
import 'widgets/custom_bottom_nav.dart';

import 'pages/home_tab.dart';
import 'pages/explore_tab.dart';
import 'pages/profile_tab.dart';

void main() {
  runApp(TravelGuideApp());
}

class TravelGuideApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Travel Guide",
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {

  int currentIndex = 0;

  final pages = [
    HomeTab(),
    ExploreTab(),
    ProfileTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: CustomAppBar(title: "Travel Guide"),

      drawer: CustomDrawer(),

      body: pages[currentIndex],

      bottomNavigationBar: CustomBottomNav(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}