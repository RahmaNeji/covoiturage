import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 2,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            leading: Icon(Icons.message),
            title: Text('Vous avez reçu un nouveau message.'),
            subtitle: Text('Il y a 2 minutes'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.directions_car),
            title: Text('Votre conducteur est en route !'),
            subtitle: Text('Il y a 10 minutes'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.star),
            title: Text('N\'oubliez pas de noter votre trajet.'),
            subtitle: Text('Il y a 1 heure'),
          ),
        ],
      ),
    );
  }
}
