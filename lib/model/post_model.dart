class PostModel {
  final String username;
  final String profileImage;
  final List<String> images;

  bool isLiked;
  bool isSaved;

  PostModel({
    required this.username,
    required this.profileImage,
    required this.images,
    this.isLiked = false,
    this.isSaved = false,
  });
}