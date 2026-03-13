import 'package:flutter/cupertino.dart';

import '../model/post_model.dart';

class FeedProvider extends ChangeNotifier {

  List<PostModel> posts = [

    PostModel(
      username: "john_doe",
      profileImage: "https://i.pravatar.cc/150?img=1",
      images: [
        "https://picsum.photos/500/600?1",
        "https://picsum.photos/500/600?2",
        "https://picsum.photos/500/600?3",
      ],
    ),

    PostModel(
      username: "alex",
      profileImage: "https://i.pravatar.cc/150?img=2",
      images: [
        "https://picsum.photos/500/600?4",
      ],
    ),
  ];

  void toggleLike(int index) {
    posts[index].isLiked = !posts[index].isLiked;
    notifyListeners();
  }

  void toggleSave(int index) {
    posts[index].isSaved = !posts[index].isSaved;
    notifyListeners();
  }
}