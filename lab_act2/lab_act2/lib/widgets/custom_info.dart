import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imagePath,
    this.date = '',
    this.onTap,
  });

  final String name;
  final String post;
  final String description;
  final String? imagePath;
  final String date;
  final VoidCallback? onTap;

  Widget _buildLeadingVisual() {
    if (imagePath != null && imagePath!.isNotEmpty) {
      final ImageProvider provider = imagePath!.startsWith('assets/')
          ? AssetImage(imagePath!)
          : NetworkImage(imagePath!) as ImageProvider;

      return CircleAvatar(
        radius: ScreenUtil().setSp(25),
        backgroundImage: provider,
      );
    }

    return Icon(
      Icons.person,
      size: ScreenUtil().setSp(50),
      color: Colors.black87,
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(ScreenUtil().setSp(15)),
        child: Row(
          children: [
            _buildLeadingVisual(),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(20),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                  ),
                  if (date.isNotEmpty)
                    CustomText(
                      text: date,
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey,
                    ),
                ],
              ),
            ),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}