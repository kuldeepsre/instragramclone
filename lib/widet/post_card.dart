import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/feed_provider.dart';
import 'carousel_widget.dart';

class PostCard extends StatelessWidget {

  final int index;

  const PostCard({super.key, required this.index});

  void showSnackbar(BuildContext context){

    ScaffoldMessenger.of(context).showSnackBar(

      const SnackBar(
        content: Text("Feature not implemented"),
        duration: Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<FeedProvider>(context);
    final post = provider.posts[index];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        ListTile(
          leading: CircleAvatar(
            backgroundImage: NetworkImage(post.profileImage),
          ),

          title: Text(post.username),

          trailing: const Icon(Icons.more_vert),
        ),

        CarouselWidget(images: post.images),

        Row(
          children: [

            IconButton(
              icon: Icon(
                post.isLiked
                    ? Icons.favorite
                    : Icons.favorite_border,

                color: post.isLiked
                    ? Colors.red
                    : Colors.black,
              ),

              onPressed: (){
                provider.toggleLike(index);
              },
            ),

            IconButton(
              icon: const Icon(Icons.comment_outlined),
              onPressed: (){
                showSnackbar(context);
              },
            ),

            IconButton(
              icon: const Icon(Icons.send),
              onPressed: (){
                showSnackbar(context);
              },
            ),

            const Spacer(),

            IconButton(
              icon: Icon(
                post.isSaved
                    ? Icons.bookmark
                    : Icons.bookmark_border,
              ),

              onPressed: (){
                provider.toggleSave(index);
              },
            ),
          ],
        ),
      ],
    );
  }
}