import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../widgets/post_card.dart';
import 'profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Mock des posts
  List<PostModel> get mockPosts => [
    PostModel(
      username: 'Alex T.',
      content: 'Quelqu’un a les anciens sujets d’algèbre ?',
      mediaUrl: '',
      mediaType: MediaType.none,
      time: 'Il y a 1h',
      likes: 12,
      comments: 4,
    ),
    PostModel(
      username: 'Mariam K.',
      content: 'Annonce : chambre dispo proche campus 🏠',
      mediaUrl: 'https://picsum.photos/400/300',
      mediaType: MediaType.image,
      time: 'Il y a 3h',
      likes: 45,
      comments: 18,
    ),
    PostModel(
      username: 'Lucas P.',
      content: 'Petit aperçu de notre event étudiant 🎉',
      mediaUrl: '',
      mediaType: MediaType.video,
      time: 'Il y a 6h',
      likes: 89,
      comments: 22,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        title: SizedBox(
          height: 150, // taille du logo
          child: Image.asset('assets/images/logo.png'),
        ),
        leading: IconButton(
          icon: const CircleAvatar(
            backgroundColor: Colors.grey,
            child: Icon(Icons.person, color: Colors.white),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            );
          },
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: mockPosts.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: PostCard(post: mockPosts[index]),
          );
        },
      ),
    );
  }
}
