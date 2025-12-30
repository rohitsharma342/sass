class PostModel {
  final String id;
  final String authorId;
  final String authorName;
  final String authorRole;
  final String authorAvatarUrl;
  final String content;
  final DateTime createdAt;
  final int likes;
  final int comments;
  final List<String> tags;

  PostModel({
    required this.id,
    required this.authorId,
    required this.authorName,
    required this.authorRole,
    required this.authorAvatarUrl,
    required this.content,
    required this.createdAt,
    required this.likes,
    required this.comments,
    required this.tags,
  });
}
