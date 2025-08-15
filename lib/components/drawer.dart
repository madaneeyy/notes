import 'package:flutter/material.dart';
import 'package:notes_app/Pages/settings_page.dart';
import 'package:notes_app/components/drawerTile.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(child: Icon(Icons.notes)),
          drawerTile(
            title: 'Notes',
            leading: Icon(Icons.note),
            onTap: () => Navigator.pop(context),
          ),
          drawerTile(
            title: 'Settings',
            leading: Icon(Icons.settings),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SettingsPage()),
            ),
          ),
        ],
      ),
    );
  }
}
