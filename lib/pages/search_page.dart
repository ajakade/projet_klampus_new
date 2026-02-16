import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  String query = "";

  // Mock des résultats
  final List<Map<String, String>> mockUsers = [
    {"name": "Alice Dupont", "avatar": "https://i.pravatar.cc/150?img=1"},
    {"name": "Bob Martin", "avatar": "https://i.pravatar.cc/150?img=2"},
    {"name": "Charlie Durand", "avatar": "https://i.pravatar.cc/150?img=3"},
    {"name": "David Petit", "avatar": "https://i.pravatar.cc/150?img=4"},
  ];

  @override
  Widget build(BuildContext context) {
    // Filtrage en fonction de la query
    final results = mockUsers
        .where((user) =>
        user["name"]!.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Recherche"),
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
                hintText: "Rechercher un utilisateur ou un groupe",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          // Résultats
          Expanded(
            child: results.isEmpty
                ? const Center(child: Text("Aucun résultat"))
                : ListView.builder(
              itemCount: results.length,
              itemBuilder: (context, index) {
                final user = results[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(user["avatar"]!),
                  ),
                  title: Text(user["name"]!),
                  subtitle: const Text("Étudiant"),
                  onTap: () {
                    // Ici on pourrait ouvrir la page profil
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
