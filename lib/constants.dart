import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

FirebaseAuth auth = FirebaseAuth.instance;

signOut() async {
  await FirebaseAuth.instance.signOut();
}

var defaultBackgroundColor = const Color(0xFF0D0F1B);
var appBarColor = const Color(0xFF111322);

var myAppBar = AppBar(
  backgroundColor: appBarColor,
  title: const Text('Life Grid'),
  centerTitle: false,
);

var drawerTextColor = const TextStyle(
  color: Colors.white,
);

var tilePadding = const EdgeInsets.only(left: 8.0, right: 8, top: 8);

var myDrawer = Drawer(
  backgroundColor: const Color(0xFF111322),
  elevation: 0,
  child: Column(
    children: [
      const DrawerHeader(
        child: Center(
          child: Text(
            'Life Grid',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
      Padding(
        padding: tilePadding,
        child: ListTile(
          leading: const Icon(Icons.grid_view, color: Colors.white),
          title: Text('L I F E', style: drawerTextColor),
        ),
      ),
      Padding(
        padding: tilePadding,
        child: ListTile(
          leading: const Icon(Icons.calendar_today, color: Colors.white),
          title: Text('Y E A R', style: drawerTextColor),
        ),
      ),
      Padding(
        padding: tilePadding,
        child: ListTile(
          leading: const Icon(Icons.calendar_month, color: Colors.white),
          title: Text('M O N T H', style: drawerTextColor),
        ),
      ),
      Padding(
        padding: tilePadding,
        child: ListTile(
          leading: const Icon(Icons.view_week, color: Colors.white),
          title: Text('W E E K', style: drawerTextColor),
        ),
      ),
      Padding(
        padding: tilePadding,
        child: ListTile(
          leading: const Icon(Icons.today, color: Colors.white),
          title: Text('D A Y', style: drawerTextColor),
        ),
      ),
      const Spacer(),
      Padding(
        padding: tilePadding,
        child: ListTile(
          onTap: signOut,
          leading: const Icon(Icons.logout, color: Colors.white),
          title: Text('L O G O U T', style: drawerTextColor),
        ),
      ),
    ],
  ),
);
