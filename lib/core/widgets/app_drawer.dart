import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(child: Text("Menu")),

          ListTile(
            leading: const Icon(Icons.home, size: 40, color: Colors.blue),
             trailing: const Icon(Icons.arrow_forward_ios),
            title: const Text("Home"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/home');
            },
          ),

          ListTile(
            leading: const Icon(Icons.countertops, size: 40, color: Colors.blue),
             trailing: const Icon(Icons.arrow_forward_ios),
            title: const Text("Counter"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/counter');
            },
          ),
          
          ListTile(
            title: Text("Post List"),
            subtitle: const Text('Post List'),
            leading: const Icon(Icons.list, size: 40, color: Colors.blue),
            trailing: const Icon(Icons.list),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/posts');
            },
          ),
          
          ListTile(
            title: Text("Logout"),
            subtitle: const Text('Logout from app'),
            leading: const Icon(Icons.logout, size: 40, color: Colors.blue),
            trailing: const Icon(Icons.logout),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/login');
            },
          ),
        ],
      ),
    );
  }
}
