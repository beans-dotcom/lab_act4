import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_info.dart' as notif;
import 'detail_screen.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = List.generate(
      20,
      (index) => {
        'name': index == 0 ? 'Test' : 'User ${index + 1}',
        'post': index == 0 ? 'Post' : 'Update #${index + 1}',
        'description': index == 0
            ? 'Description'
            : 'Notification details for item ${index + 1}',
        'date': index == 0 ? 'December 2024' : 'December ${index + 1}',
        'numOfLikes': index == 0 ? 0 : (index + 1) * 5,
        'imagePath': index % 2 == 0 ? 'assets/images/noha1 (3).jpg' : null,
      },
    );

    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = notifications[index];
          final String? imgPath = item['imagePath'] as String?;

          return notif.CustomInfo(
            name: item['name'] as String,
            post: item['post'] as String,
            description: item['description'] as String,
            date: item['date'] as String,
            imagePath: imgPath,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailScreen(
                    userName: item['name'] as String,
                    postContent: '${item['post']} — ${item['description']}',
                    date: item['date'] as String,
                    numOfLikes: item['numOfLikes'] as int,
                    imageUrl: imgPath ?? '',
                    profileImageUrl: imgPath ?? '',
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}