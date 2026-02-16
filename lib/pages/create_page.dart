import 'package:flutter/material.dart';
import '../models/post_model.dart';

class CreatePage extends StatefulWidget {
  final Function(PostModel)? onPostCreated;

  const CreatePage({super.key, this.onPostCreated});

  @override
  State<CreatePage> createState() => _CreatePageState();
}

class _CreatePageState extends State<CreatePage> {
  final TextEditingController _textController = TextEditingController();
  MediaType selectedMediaType = MediaType.none;
  String mediaUrl = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Créer une publication"),
        backgroundColor: Colors.blue,
        actions: [
          TextButton(
            onPressed: () {
              if (_textController.text.isEmpty && selectedMediaType == MediaType.none) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Ajoutez du texte ou un média")),
                );
                return;
              }

              final newPost = PostModel(
                username: "Moi",
                content: _textController.text,
                mediaType: selectedMediaType,
                mediaUrl: mediaUrl,
                time: "À l’instant",
                likes: 0,
                comments: 0,
              );

              if (widget.onPostCreated != null) {
                widget.onPostCreated!(newPost);
              }

              Navigator.pop(context); // retourne au feed
            },
            child: const Text(
              "Publier",
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Zone de texte
            TextField(
              controller: _textController,
              maxLines: null,
              decoration: const InputDecoration(
                hintText: "Quoi de neuf ?",
                border: InputBorder.none,
              ),
            ),
            const SizedBox(height: 12),

            // Sélection média
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      selectedMediaType = MediaType.image;
                      mediaUrl = 'https://picsum.photos/400/300';
                    });
                  },
                  icon: const Icon(Icons.image),
                  label: const Text("Image"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                ),
                const SizedBox(width: 12),
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      selectedMediaType = MediaType.video;
                      mediaUrl = '';
                    });
                  },
                  icon: const Icon(Icons.videocam),
                  label: const Text("Vidéo"),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                ),
                const SizedBox(width: 12),
                if (selectedMediaType != MediaType.none)
                  Text(
                    selectedMediaType == MediaType.image
                        ? "Image sélectionnée"
                        : "Vidéo sélectionnée",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
              ],
            ),
            const SizedBox(height: 16),

            // Prévisualisation média
            if (selectedMediaType != MediaType.none)
              selectedMediaType == MediaType.image
                  ? ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(mediaUrl, height: 250, width: double.infinity, fit: BoxFit.cover),
              )
                  : Container(
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.black12,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: Icon(Icons.play_circle_fill, size: 60),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
