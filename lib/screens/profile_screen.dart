import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String _profileName = 'Neomi Gabejan';

  static const String _profilePicture =
      'assets/images/myprofile/profile_pic.jpg';

  static const String _coverPhoto =
      'assets/images/myprofile/cover_photo.jpg';

  static const List<String> _photoList = [
    'assets/images/myprofile/grid1.jpg',
    'assets/images/myprofile/grid2.jpg',
    'assets/images/myprofile/grid3.jpg',
    'assets/images/myprofile/grid4.jpg',
    'assets/images/myprofile/grid5.jpg',
    'assets/images/myprofile/grid6.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            SizedBox(height: ScreenUtil().setHeight(55)),
            _info(),

            DefaultTabController(
              length: 3,
              child: Column(
                children: [
                  const TabBar(
                    labelColor: Colors.blue,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: Colors.blue,
                    tabs: [
                      Tab(text: 'Posts'),
                      Tab(text: 'About'),
                      Tab(text: 'Photos'),
                    ],
                  ),

                  SizedBox(
                    height: 600,
                    child: TabBarView(
                      children: [
                        SingleChildScrollView(child: _posts()),
                        SingleChildScrollView(child: _about()),
                        _photos(),
                      ],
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

  // COVER PHOTO AND PROFILE PICTURE
  Widget _header() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(16),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SafeImage(
              _coverPhoto,
              height: ScreenUtil().setHeight(180),
            ),
          ),

          Positioned(
            bottom: -45,
            left: ScreenUtil().setWidth(15),
            child: Container(
              padding: EdgeInsets.all(ScreenUtil().setWidth(4)),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: AssetAvatar(
                path: _profilePicture,
                radius: ScreenUtil().setSp(46),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // PROFILE INFORMATION
  Widget _info() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: _profileName,
            fontSize: ScreenUtil().setSp(22),
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),

          SizedBox(height: ScreenUtil().setHeight(10)),

          Row(
            children: [
              _stat('500', 'Followers'),
              SizedBox(width: ScreenUtil().setWidth(35)),
              _stat('250', 'Following'),
            ],
          ),

          SizedBox(height: ScreenUtil().setHeight(15)),

          Row(
            children: [
              CustomButton(
                buttonName: 'Follow',
                onPressed: () {},
              ),

              SizedBox(width: ScreenUtil().setWidth(10)),

              CustomButton(
                buttonName: 'Message',
                buttonType: 'outlined',
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stat(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: value,
          fontSize: ScreenUtil().setSp(16),
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        CustomText(
          text: label,
          fontSize: ScreenUtil().setSp(12),
          color: Colors.grey,
        ),
      ],
    );
  }

  // POSTS TAB
  Widget _posts() {
    return Column(
      children: [
        NewsFeedCard(
          userName: _profileName,
          postContent: 'Wazzap geng',
          numOfLikes: 21,
          date: 'October 11',
          profileImage: _profilePicture,
        ),

        NewsFeedCard(
          userName: _profileName,
          postContent: 'Bell Church!',
          numOfLikes: 100,
          date: 'October 11',
          profileImage: _profilePicture,
          postImage: 'assets/images/myprofile/post.jpg',
        ),

        NewsFeedCard(
          userName: _profileName,
          postContent: 'My Spirit Animal',
          numOfLikes: 100,
          date: 'October 11',
          profileImage: _profilePicture,
          postImage: 'assets/images/myprofile/post2.jpg',
        ),
      ],
    );
  }

  // ABOUT TAB
  Widget _about() {
    return Column(
      children: [
        CustomInformation(
          name: 'Works',
          post: 'Krusty Crab',
          description: 'Description',
          profileImage: 'assets/images/myprofile/works.png',
          date: '2019 - Present',
          atProfile: true,
        ),

        CustomInformation(
          name: 'Studies at',
          post: 'National University',
          description: 'BSIT Major in Mobile Programming',
          profileImage: 'assets/images/myprofile/NU.png',
          date: '2015 - 2019',
          atProfile: true,
        ),

        const CustomInformation(
          name: 'In a relationship',
          post: 'Manila',
          description: 'since 2021',
          date: '2021 - Present',
          icon: Icons.favorite,
          atProfile: true,
        ),
      ],
    );
  }

  // PHOTOS TAB
  Widget _photos() {
    return GridView.builder(
      primary: false,
      padding: EdgeInsets.all(ScreenUtil().setWidth(8)),
      itemCount: _photoList.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: ScreenUtil().setWidth(5),
        mainAxisSpacing: ScreenUtil().setHeight(5),
      ),
      itemBuilder: (context, index) {
        return SafeImage(_photoList[index]);
      },
    );
  }
}
