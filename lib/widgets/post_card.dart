import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../pages/comments_page.dart';
import 'package:share_plus/share_plus.dart';



class PostCard extends StatefulWidget {
  final PostModel post;

  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> with SingleTickerProviderStateMixin {
  late bool isLiked;
  late int likeCount;
  late int commentCount;

  // animation
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool showHeart = false;

  @override
  void initState() {
    super.initState();
    isLiked = widget.post.isLiked;
    likeCount = widget.post.likes;
    commentCount = widget.post.comments;

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void toggleLike() {
    setState(() {
      if (isLiked) {
        likeCount--;
      } else {
        likeCount++;
      }
      isLiked = !isLiked;
    });
  }

  void addComment() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CommentsPage(postContent: widget.post.content),
      ),
    );
  }

  void onDoubleTap() {
    if (!isLiked) {
      toggleLike();
    }
    setState(() {
      showHeart = true;
    });
    _controller.forward(from: 0).then((_) {
      setState(() {
        showHeart = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;

    return GestureDetector(
      onDoubleTap: onDoubleTap,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 8),
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.black12),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // HEADER
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.grey,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(post.username,
                              style: const TextStyle(fontWeight: FontWeight.bold)),
                          Text(post.time,
                              style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                    const Icon(Icons.more_vert),
                  ],
                ),

                const SizedBox(height: 10),

                // TEXTE
                Text(post.content, style: const TextStyle(fontSize: 15)),

                const SizedBox(height: 10),

                // MEDIA
                if (post.mediaType == MediaType.image)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(post.mediaUrl),
                  ),

                if (post.mediaType == MediaType.video)
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Icon(Icons.play_circle_fill,
                          color: Colors.white, size: 60),
                    ),
                  ),

                const SizedBox(height: 12),

                // ACTIONS
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // LIKE
                    GestureDetector(
                      onTap: toggleLike,
                      child: Row(
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),
                            child: Icon(
                              isLiked ? Icons.favorite : Icons.favorite_border,
                              key: ValueKey(isLiked),
                              color: isLiked ? Colors.red : Colors.black,
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text('$likeCount'),
                        ],
                      ),
                    ),

                    // COMMENT
                    GestureDetector(
                      onTap: addComment,
                      child: Row(
                        children: [
                          const Icon(Icons.comment, size: 20),
                          const SizedBox(width: 6),
                          Text('$commentCount'),
                        ],
                      ),
                    ),

                    // SHARE
                    GestureDetector(
                      onTap: () {
                        final contentToShare = '${post.username} a publié :\n"${post.content}"';
                        Share.share(
                          '${post.username} a publié :\n"${post.content}"',
                          subject: 'Klampus Post',
                        );
                      },
                      child: const Icon(Icons.share, size: 20),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ❤️ Animation double tap
          if (showHeart)
            ScaleTransition(
              scale: _scaleAnimation,
              child: const Icon(
                Icons.favorite,
                color: Colors.redAccent,
                size: 100,
              ),
            ),
        ],
      ),
    );
  }
}
