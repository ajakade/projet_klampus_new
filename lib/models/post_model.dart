enum MediaType { none, image, video }

class PostModel {
  final String username;
  final String content;
  final String mediaUrl;
  final MediaType mediaType;
  final String time;

  int likes;
  bool isLiked;

  int comments; // nombre de commentaires
  // plus tard on pourra mettre List<Comment> pour stocker les vrais commentaires

  PostModel({
    required this.username,
    required this.content,
    required this.mediaUrl,
    required this.mediaType,
    required this.time,
    this.likes = 0,
    this.isLiked = false,
    this.comments = 0,
  });
}
