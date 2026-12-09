import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imagePath;
  final String? profileImageUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 8,
    this.hasImage = false,
    required this.date,
    this.imagePath,
    this.profileImageUrl,
  });

  void _navigateToDetail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailScreen(
          userName: userName,
          postContent: postContent,
          date: date,
          numOfLikes: numOfLikes,
          imageUrl: hasImage && imagePath != null ? imagePath! : '',
          profileImageUrl: profileImageUrl ?? '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: InkWell(
        onTap: () => _navigateToDetail(context),
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  profileImageUrl != null && profileImageUrl!.isNotEmpty
                      ? CircleAvatar(
                          radius: ScreenUtil().setSp(16),
                          backgroundImage: profileImageUrl!.startsWith('assets/')
                              ? AssetImage(profileImageUrl!)
                              : NetworkImage(profileImageUrl!) as ImageProvider,
                        )
                      : const Icon(Icons.person),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          const Icon(Icons.public, color: Colors.grey, size: 15),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              hasImage && imagePath != null
                  ? Container(
                      width: double.infinity,
                      constraints: BoxConstraints(
                        maxHeight: ScreenUtil().setHeight(300),
                      ),
                      child: Image.asset(imagePath!, fit: BoxFit.cover),
                    )
                  : const SizedBox.shrink(),
              SizedBox(height: ScreenUtil().setHeight(5)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () => _navigateToDetail(context),
                    icon: const Icon(Icons.thumb_up, color: FB_DARK_PRIMARY),
                    label: CustomText(
                      text: numOfLikes.toString(),
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => _navigateToDetail(context),
                    icon: const Icon(Icons.comment, color: FB_DARK_PRIMARY),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => _navigateToDetail(context),
                    icon: const Icon(Icons.redo, color: FB_DARK_PRIMARY),
                    label: CustomText(
                      text: 'Share',
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}