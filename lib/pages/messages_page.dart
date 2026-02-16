import 'package:flutter/material.dart';

class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  final TextEditingController _searchController = TextEditingController();
  String query = "";

  // Mock des conversations
  final List<Map<String, String>> mockChats = [
    {
      "name": "Alice Dupont",
      "avatar": "https://i.pravatar.cc/150?img=1",
      "lastMessage": "Salut, tu as vu le post de Klampus ?",
      "time": "12:45"
    },
    {
      "name": "Bob Martin",
      "avatar": "https://i.pravatar.cc/150?img=2",
      "lastMessage": "On se voit ce soir ?",
      "time": "11:30"
    },
    {
      "name": "Charlie Durand",
      "avatar": "https://i.pravatar.cc/150?img=3",
      "lastMessage": "J’ai ajouté un nouveau post !",
      "time": "Hier"
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Filtrage des conversations selon la recherche
    final results = mockChats
        .where((chat) =>
    chat["name"]!.toLowerCase().contains(query.toLowerCase()) ||
        chat["lastMessage"]!.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Messages"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          // Barre de recherche
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              onChanged: (val) {
                setState(() {
                  query = val;
                });
              },
              decoration: InputDecoration(
                hintText: "Rechercher une conversation",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // Liste des conversations
          Expanded(
            child: results.isEmpty
                ? const Center(child: Text("Aucune conversation"))
                : ListView.builder(
              itemCount: results.length,
              itemBuilder: (context, index) {
                final chat = results[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(chat["avatar"]!),
                  ),
                  title: Text(chat["name"]!),
                  subtitle: Text(chat["lastMessage"]!),
                  trailing: Text(chat["time"]!),
                  onTap: () {
                    // Ici on pourrait ouvrir une page chat réelle
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ChatPage(name: chat["name"]!),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Page chat mock
class ChatPage extends StatelessWidget {
  final String name;
  const ChatPage({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Text("Ici la conversation avec $name"),
      ),
    );
  }
}
