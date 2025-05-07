import 'package:covoiturage_mobile/core/widgets/app_appbar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:badges/badges.dart' as badges;

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  // Couleurs de l'application
  static const _primaryColor = Color(0xFF008955);
  static const _greyTextColor = Color(0xFF9FA5C0);
  static const _cardColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppAppbar(title: "Messages"),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Rechercher des messages",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  // ignore: deprecated_member_use
                  borderSide: BorderSide(
                    // ignore: deprecated_member_use
                    color: _greyTextColor.withOpacity(0.3),
                  ),
                ),
                filled: true,
                // ignore: deprecated_member_use
                fillColor: _greyTextColor.withOpacity(0.05),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                final messages = [
                  {
                    "name": "Ahmed Ben Salah",
                    "message": "Bonjour, à quelle heure partons-nous demain ?",
                    "time": "10:30",
                    "unread": true,
                    "avatar": "https://randomuser.me/api/portraits/men/30.jpg",
                  },
                  {
                    "name": "Mohamed Ali",
                    "message": "Je serai là dans 10 minutes",
                    "time": "Hier",
                    "unread": false,
                    "avatar": "https://randomuser.me/api/portraits/men/32.jpg",
                  },
                  {
                    "name": "Fatma Ben Ammar",
                    "message": "Merci pour le trajet !",
                    "time": "12 juin",
                    "unread": false,
                    "avatar":
                        "https://randomuser.me/api/portraits/women/33.jpg",
                  },
                  {
                    "name": "Samir Khemiri",
                    "message": "Pouvons-nous changer le point de rencontre ?",
                    "time": "10 juin",
                    "unread": true,
                    "avatar": "https://randomuser.me/api/portraits/men/34.jpg",
                  },
                  {
                    "name": "Support Covoiturage",
                    "message": "Votre paiement a été accepté",
                    "time": "5 juin",
                    "unread": false,
                    "avatar": "https://randomuser.me/api/portraits/lego/5.jpg",
                  },
                ];
                final message = messages[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: _cardColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        // ignore: deprecated_member_use
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ListTile(
                    leading: badges.Badge(
                      badgeStyle: const badges.BadgeStyle(
                        badgeColor: _primaryColor,
                        padding: EdgeInsets.all(5),
                      ),
                      position: badges.BadgePosition.bottomEnd(
                        bottom: 8,
                        end: 8,
                      ),
                      showBadge: message["unread"] as bool,
                      child: CircleAvatar(
                        radius: 24,
                        backgroundImage: NetworkImage(
                          message["avatar"] as String,
                        ),
                      ),
                    ),
                    title: Text(
                      message["name"] as String,
                      style: GoogleFonts.poppins(
                        fontWeight:
                            message["unread"] as bool
                                ? FontWeight.w600
                                : FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      message["message"] as String,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: _greyTextColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          message["time"] as String,
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: _greyTextColor,
                          ),
                        ),
                        if (message["unread"] as bool)
                          Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(
                              color: _primaryColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    onTap:
                        () => _openChat(
                          context,
                          message["name"] as String,
                          message["avatar"] as String,
                        ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _openChat(BuildContext context, String name, String avatar) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatScreen(name: name, avatar: avatar),
      ),
    );
  }
}

class ChatScreen extends StatelessWidget {
  final String name;
  final String avatar;

  const ChatScreen({super.key, required this.name, required this.avatar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(backgroundImage: NetworkImage(avatar)),
            const SizedBox(width: 10),
            Text(name),
          ],
        ),
      ),
      body: const Center(child: Text("Écran de chat")),
    );
  }
}
