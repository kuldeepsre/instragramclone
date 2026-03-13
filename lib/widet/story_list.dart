import 'package:flutter/material.dart';

class StoryList extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      height: 100,

      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 10,
        itemBuilder: (context,index){

          return Padding(
            padding: const EdgeInsets.all(8),

            child: Column(
              children: [

                CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(
                    "https://i.pravatar.cc/150?img=$index",
                  ),
                ),

                const SizedBox(height: 5),

                Text("User$index",
                    style: const TextStyle(fontSize: 12))
              ],
            ),
          );
        },
      ),
    );
  }
}