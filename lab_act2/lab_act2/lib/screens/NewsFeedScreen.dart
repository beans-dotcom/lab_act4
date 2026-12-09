import 'package:flutter/material.dart';

import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Customize your posts here!
    final List<Map<String, dynamic>> posts = [
      {
        'userName': 'Kerwin Konoha Ninja ',
        'postContent': 'Uncle ni Rene, kapatid ni Rovelyn. Paki-follow guys si Kerwin Noha. Kapatid ni Rovelyn, uncle ni Bobet.',
        'date': 'October 11',
        'numOfLikes': 20,
        'hasImage': true, // Text-only post
        'imagePath': 'assets/images/noha1_1.jpg', // Path to your image asset
      },
      {
        'userName': 'Kerwin Hokage Ninja',
        'postContent': 'Uncle ni Naruto, Asawa ni Kushina. Paki-follow guys si Kerwin Hokage Ninja. Asawa ni Kushina, uncle ni Naruto.',
        'date': 'December 2',
        'numOfLikes': 150,
        'hasImage': true, // Post with an image
        'imagePath': 'assets/images/noha1_2.jpg', // Path to your image asset
      },
      // Add more custom posts as needed...
    ];

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostCard(
          userName: post['userName'],
          postContent: post['postContent'],
          date: post['date'],
          numOfLikes: post['numOfLikes'],
          hasImage: post['hasImage'],
          imagePath: post['imagePath'], // Pass the image path if available
        );
      },
    );
  }
}
