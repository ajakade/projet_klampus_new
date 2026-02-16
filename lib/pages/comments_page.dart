import 'package:flutter/material.dart';

class CommentsPage extends StatelessWidget {
  final String postContent;

  const CommentsPage({super.key, required this.postContent});

  @override
  Widget build(BuildContext context) {
    // mock de commentaires
    final List<String> comments = [
      "Trop cool !",
      "Je suis intéressé 😎",
      "Merci pour l'info",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Commentaires'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              postContent,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          const Divider(),
          Expanded(
            child: ListView.builder(
              itemCount: comments.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                  title: Text(comments[index]),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      hintText: "Ajouter un commentaire...",
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    // plus tard envoyer le commentaire
                  },
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

