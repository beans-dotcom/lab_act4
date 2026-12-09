import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/CustomButton.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_info.dart';
import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  ImageProvider _buildImage(String? path) {
    if (path == null || path.isEmpty) {
      return const AssetImage('assets/images/owl.jpg');
    } else if (path.startsWith('assets/')) {
      return AssetImage(path);
    } else {
      return NetworkImage(path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverAppBar(
              expandedHeight: 200.0,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                background: Image.network(
                  'https://picsum.photos/id/1018/600/400',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Transform.translate(
                          offset: const Offset(0, -40),
                          child: CircleAvatar(
                            radius: 45,
                            backgroundColor: Colors.grey[300],
                            backgroundImage: _buildImage('assets/images/profile.jpg'),
                          ),
                        ),
                        Row(
                          children: [
                            CustomButton(
                              buttonType: 'outlined',
                              buttonName: 'Follow',
                              onPressed: () {},
                            ),
                            SizedBox(width: ScreenUtil().setWidth(8)),
                            CustomButton(
                              buttonType: 'elevated',
                              buttonName: 'Message',
                              onPressed: () {},
                              fontColor: Colors.white,
                            ),
                          ],
                        ),
                      ],
                    ),
                    Transform.translate(
                      offset: const Offset(0, -30),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: 'Vincent Raphael Carlos',
                            fontSize: ScreenUtil().setSp(22),
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                          SizedBox(height: ScreenUtil().setHeight(5)),
                          Row(
                            children: [
                              CustomText(
                                text: '10.5M ',
                                fontSize: ScreenUtil().setSp(14),
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                              CustomText(
                                text: 'followers',
                                fontSize: ScreenUtil().setSp(14),
                                color: Colors.grey,
                                fontWeight: FontWeight.w600,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(15)),
                              CustomText(
                                text: '10 ',
                                fontSize: ScreenUtil().setSp(14),
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                              CustomText(
                                text: 'following',
                                fontSize: ScreenUtil().setSp(14),
                                color: Colors.grey,
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPersistentHeader(
              delegate: _SliverAppBarDelegate(
                TabBar(
                  controller: _tabController,
                  indicatorColor: BLUE_PRIMARY,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.grey,
                  tabs: const [
                    Tab(text: 'Posts'),
                    Tab(text: 'About'),
                    Tab(text: 'Photos'),
                  ],
                ),
              ),
              pinned: true,
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: [
            SingleChildScrollView(child: _posts()),
            SingleChildScrollView(child: _about()),
            _photos(),
          ],
        ),
      ),
    );
  }

  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: 'Vincent Raphael Carlos',
          postContent: 'I <3 GTA VI',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          imagePath: 'assets/images/gta vi.jpg',
        ),
        PostCard(
          userName: 'Vincent Raphael Carlos',
          postContent: 'Picture ko muna si tropa ko habang wala pang ginagawa hehe',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          imagePath: 'assets/images/images.jpg',
        ),
      ],
    );
  }

  Widget _about() {
    return Padding(
      padding: EdgeInsets.all(ScreenUtil().setWidth(16)),
      child: Column(
        children: const [
          CustomInfo(
            name: 'Education',
            post: 'National University',
            description: 'BSIT MWA',
          ),
          CustomInfo(
            name: 'Location',
            post: 'Manila',
            description: 'since 2001',
          ),
          CustomInfo(
            name: 'Works At',
            post: 'EdI sA PuSo MoU',
            description: 'since 2001',
          ),
        ],
      ),
    );
  }

  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: const EdgeInsets.all(20),
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      crossAxisCount: 2,
      children: <Widget>[
        Image.network('https://picsum.photos/id/237/400/400', fit: BoxFit.cover),
        Container(
          padding: const EdgeInsets.all(8),
          color: Colors.teal[100],
          child: Image.network('https://picsum.photos/id/1025/400/400', fit: BoxFit.cover),
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.teal[200],
            image: const DecorationImage(
              image: NetworkImage('https://picsum.photos/id/1074/400/400'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(0),
          color: Colors.teal[300],
          child: Image.network('https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg', fit: BoxFit.cover),
        ),
      ],
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar);

  final TabBar _tabBar;

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return false;
  }
}