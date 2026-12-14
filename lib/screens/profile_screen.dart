import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_font.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_info.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  static const String _profileName = 'Neomi Gabejan';
  static const String _profilePicture =
      'assets/images/myprofile/profile_pic.jpg';
  static const String _coverPhoto =
      'assets/images/myprofile/cover_photo.jpg';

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

  // POSTS TAB
  Widget _posts() {
    return Column(
      children: [
        PostCard(
          userName: _profileName,
          postContent: 'Wazzap geng',
          numOfLikes: 21,
          date: 'October 11',
          profileImageUrl: _profilePicture,
        ),
        PostCard(
          userName: _profileName,
          postContent: 'Bell Church!',
          numOfLikes: 100,
          date: 'October 11',
          imageUrl: 'assets/images/myprofile/post.jpg',
          profileImageUrl: _profilePicture,
        ),
        PostCard(
          userName: _profileName,
          postContent: 'My Spirit Animal',
          numOfLikes: 100,
          date: 'October 11',
          imageUrl: 'assets/images/myprofile/post2.jpg',
          profileImageUrl: _profilePicture,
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
          imageUrl: 'assets/images/myprofile/works.png',
          date: '2019 - Present',
          numOfLikes: 0,
        ),
        CustomInformation(
          name: 'Studies at',
          post: 'National University',
          description: 'BSIT Major in Mobile Programming',
          imageUrl: 'assets/images/myprofile/NU.png',
          date: '2015 - 2019',
          numOfLikes: 0,
        ),
        CustomInformation(
          name: 'In a relationship',
          post: 'Manila',
          description: 'since 2021',
          date: '2021 - Present',
          numOfLikes: 0,
          icon: Icon(
            Icons.favorite,
            size: 35.sp,
          ),
        ),
      ],
    );
  }

  // PHOTOS TAB
  Widget _photos() {
    final List<String> photos = [
      'assets/images/myprofile/grid1.jpg',
      'assets/images/myprofile/grid2.jpg',
      'assets/images/myprofile/grid3.jpg',
      'assets/images/myprofile/grid4.jpg',
      'assets/images/myprofile/grid5.jpg',
      'assets/images/myprofile/grid6.jpg',
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.all(8.w),
      itemCount: photos.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 5.w,
        mainAxisSpacing: 5.h,
      ),
      itemBuilder: (context, index) {
        return Image.asset(
          photos[index],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Center(
              child: Icon(Icons.broken_image, color: Colors.grey),
            );
          },
        );
      },
    );
  }

  // MAIN PROFILE SCREEN
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _tabController,
      builder: (context, child) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // COVER PHOTO AND PROFILE PICTURE
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.bottomLeft,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: Image.asset(
                        _coverPhoto,
                        height: 180.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 180.h,
                            width: double.infinity,
                            color: Colors.grey.shade300,
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.image_not_supported_outlined,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),
                    Positioned(
                      bottom: -45.h,
                      left: 15.w,
                      child: Container(
                        padding: EdgeInsets.all(4.r),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            _profilePicture,
                            width: 92.r,
                            height: 92.r,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 92.r,
                                height: 92.r,
                                color: Colors.grey.shade300,
                                alignment: Alignment.center,
                                child: Icon(
                                  Icons.person,
                                  size: 48.r,
                                  color: Colors.grey,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 55.h),

              // PROFILE NAME, FOLLOWERS, AND ACTION BUTTONS
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomFont(
                      text: _profileName,
                      fontSize: 22.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomFont(
                              text: '500',
                              fontSize: 16.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            CustomFont(
                              text: 'Followers',
                              fontSize: 12.sp,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                        SizedBox(width: 35.w),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomFont(
                              text: '250',
                              fontSize: 16.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            CustomFont(
                              text: 'Following',
                              fontSize: 12.sp,
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 15.h),
                    Row(
                      children: [
                        CustomButton(
                          buttonName: 'Follow',
                          onPressed: () {},
                        ),
                        SizedBox(width: 10.w),
                        CustomButton(
                          buttonName: 'Message',
                          buttonType: 'outlined',
                          onPressed: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 15.h),

              // PROFILE TABS
              TabBar(
                controller: _tabController,
                tabs: const [
                  Tab(text: 'Posts'),
                  Tab(text: 'About'),
                  Tab(text: 'Photos'),
                ],
                labelColor: Colors.blue,
                unselectedLabelColor: Colors.grey,
                indicatorColor: Colors.blue,
              ),

              // TAB CONTENT
              // The selected section is displayed below the TabBar.
              if (_tabController.index == 0) _posts(),
              if (_tabController.index == 1) _about(),
              if (_tabController.index == 2) _photos(),
            ],
          ),
        );
      },
    );
  }
}
