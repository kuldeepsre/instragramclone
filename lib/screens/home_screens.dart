import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/feed_provider.dart';
import '../widet/post_card.dart';
import '../widet/story_list.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<FeedProvider>(context);

    return Scaffold(

      appBar: AppBar(
        title: const Text("Instagram"),
        actions: const [
          Icon(Icons.favorite_border),
          SizedBox(width: 15),
          Icon(Icons.message_outlined),
          SizedBox(width: 10)
        ],
      ),

      body: ListView(
        children: [

          StoryList(),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: provider.posts.length,
            itemBuilder: (context,index){

            },
          )

        ],
      ),
    );
  }
}