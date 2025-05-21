import 'package:covoiturage_mobile/core/constants/app_colors.dart';
import 'package:covoiturage_mobile/core/widgets/app_appbar.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:badges/badges.dart' as badges;
import 'package:intl/intl.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  final List<Map<String, dynamic>> messages = [
    {
      "name": "Ahmed Ben Salah",
      "message": "Bonjour, à quelle heure partons-nous demain ?",
      "time": DateTime.now().subtract(const Duration(minutes: 30)),
      "unread": true,
      "avatar": "https://randomuser.me/api/portraits/men/30.jpg",
      "messages": [
        {
          "text": "Bonjour, je suis intéressé par votre trajet demain",
          "time": DateTime.now().subtract(const Duration(hours: 2)),
          "isMe": false,
        },
        {
          "text":
              "Bonjour Ahmed, oui il reste des places. À quelle heure souhaitez-vous partir ?",
          "time": DateTime.now().subtract(const Duration(hours: 1)),
          "isMe": true,
        },
        {
          "text": "Je préfère partir vers 8h si possible",
          "time": DateTime.now().subtract(const Duration(minutes: 45)),
          "isMe": false,
        },
        {
          "text":
              "8h ça me convient parfaitement. Je vous enverrai le point de RDV",
          "time": DateTime.now().subtract(const Duration(minutes: 30)),
          "isMe": true,
        },
      ],
    },
    {
      "name": "Mohamed Ali",
      "message": "Je serai là dans 10 minutes",
      "time": DateTime.now().subtract(const Duration(days: 1)),
      "unread": false,
      "avatar": "https://randomuser.me/api/portraits/men/32.jpg",
      "messages": [
        {
          "text": "Où êtes-vous exactement ?",
          "time": DateTime.now().subtract(const Duration(days: 1, hours: 1)),
          "isMe": false,
        },
        {
          "text": "Je suis près du café central",
          "time": DateTime.now().subtract(const Duration(days: 1, minutes: 45)),
          "isMe": true,
        },
        {
          "text": "J'arrive dans 10 minutes",
          "time": DateTime.now().subtract(const Duration(days: 1, minutes: 30)),
          "isMe": false,
        },
      ],
    },
    {
      "name": "Fatma Ben Ammar",
      "message": "Merci pour le trajet !",
      "time": DateTime.now().subtract(const Duration(days: 7)),
      "unread": false,
      "avatar": "https://randomuser.me/api/portraits/women/33.jpg",
      "messages": [
        {
          "text": "Le trajet s'est bien passé ?",
          "time": DateTime.now().subtract(const Duration(days: 7, hours: 3)),
          "isMe": true,
        },
        {
          "text": "Oui très bien, merci beaucoup !",
          "time": DateTime.now().subtract(const Duration(days: 7, hours: 2)),
          "isMe": false,
        },
      ],
    },
  ];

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
                  borderSide: BorderSide(
                    // ignore: deprecated_member_use
                    color: AppColors.greyTextColor.withOpacity(0.3),
                  ),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                final message = messages[index];
                final time = message["time"] as DateTime;
                final timeString = _formatTime(time);

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: AppColors.cardColor,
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
                        badgeColor: AppColors.primaryColor,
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
                        color: AppColors.greyTextColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          timeString,
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: AppColors.greyTextColor,
                          ),
                        ),
                        if (message["unread"] as bool)
                          Container(
                            width: 10,
                            height: 10,
                            decoration: const BoxDecoration(
                              color: AppColors.primaryColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    onTap: () => _openChat(context, message),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final messageDay = DateTime(time.year, time.month, time.day);

    if (messageDay == today) {
      return DateFormat('HH:mm').format(time);
    } else if (messageDay == yesterday) {
      return 'Hier';
    } else if (now.difference(time).inDays < 7) {
      return DateFormat('EEEE').format(time);
    } else {
      return DateFormat('dd/MM/yyyy').format(time);
    }
  }

  void _openChat(BuildContext context, Map<String, dynamic> conversation) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder:
            (context) => ChatScreen(
              name: conversation["name"] as String,
              avatar: conversation["avatar"] as String,
              messages: List<Map<String, dynamic>>.from(
                conversation["messages"],
              ),
            ),
      ),
    ).then((_) {
      // Marquer comme lu quand on revient de la conversation
      setState(() {
        conversation["unread"] = false;
      });
    });
  }
}

class ChatScreen extends StatefulWidget {
  final String name;
  final String avatar;
  final List<Map<String, dynamic>> messages;

  const ChatScreen({
    super.key,
    required this.name,
    required this.avatar,
    required this.messages,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _messages.addAll(widget.messages);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(backgroundImage: NetworkImage(widget.avatar)),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.name,
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                Text(
                  'En ligne',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.greyTextColor,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              // Options supplémentaires
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final isMe = message["isMe"] as bool;

                return Align(
                  alignment:
                      isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color:
                          isMe
                              // ignore: deprecated_member_use
                              ? AppColors.primaryColor.withOpacity(0.1)
                              : Colors.grey[200],
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(16),
                        topRight: const Radius.circular(16),
                        bottomLeft:
                            isMe
                                ? const Radius.circular(16)
                                : const Radius.circular(0),
                        bottomRight:
                            isMe
                                ? const Radius.circular(0)
                                : const Radius.circular(16),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          message["text"] as String,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          DateFormat(
                            'HH:mm',
                          ).format(message["time"] as DateTime),
                          style: GoogleFonts.poppins(
                            fontSize: 10,
                            color: AppColors.greyTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.attach_file),
                  onPressed: () {
                    // Ajouter une pièce jointe
                  },
                ),
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: "Écrire un message...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(25),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.grey[200],
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  color: AppColors.primaryColor,
                  onPressed: () {
                    if (_messageController.text.trim().isNotEmpty) {
                      setState(() {
                        _messages.add({
                          "text": _messageController.text,
                          "time": DateTime.now(),
                          "isMe": true,
                        });
                        _messageController.clear();
                        _scrollToBottom();
                      });
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}
