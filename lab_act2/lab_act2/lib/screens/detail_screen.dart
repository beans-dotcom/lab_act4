import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    required this.date,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likeCount;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.numOfLikes;
  }

  Widget _buildPostImage(String path) {
    if (path.isEmpty) {
      return const SizedBox.shrink();
    }

    final Widget imageWidget = path.startsWith('assets/')
        ? Image.asset(path, fit: BoxFit.cover)
        : Image.network(path, fit: BoxFit.cover);

    return SizedBox(
      width: double.infinity,
      height: ScreenUtil().setHeight(240),
      child: imageWidget,
    );
  }

  Widget _buildProfileAvatar() {
    if (widget.profileImageUrl.isEmpty) {
      return const Icon(Icons.person);
    }

    final ImageProvider provider = widget.profileImageUrl.startsWith('assets/')
        ? AssetImage(widget.profileImageUrl)
        : NetworkImage(widget.profileImageUrl) as ImageProvider;

    return CircleAvatar(
      radius: ScreenUtil().setSp(22),
      backgroundImage: provider,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
        centerTitle: true,
        title: CustomText(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(20),
          color: Colors.black,
          fontWeight: FontWeight.w600,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPostImage(widget.imageUrl),
            SizedBox(height: ScreenUtil().setHeight(16)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _buildProfileAvatar(),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: widget.userName,
                        fontSize: ScreenUtil().setSp(18),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomText(
                            text: widget.date,
                            fontSize: ScreenUtil().setSp(14),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(5)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(16),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(14)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
              child: CustomText(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(16),
                color: Colors.black,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(24)),
            const Divider(height: 1),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _likeCount++;
                      });
                    },
                    icon: const Icon(Icons.thumb_up, color: FB_DARK_PRIMARY),
                    label: CustomText(
                      text: _likeCount == 0 ? 'Like' : _likeCount.toString(),
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.comment, color: FB_DARK_PRIMARY),
                    label: CustomText(
                      text: 'Comment',
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.redo, color: FB_DARK_PRIMARY),
                    label: CustomText(
                      text: 'Share',
                      fontSize: ScreenUtil().setSp(12),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}