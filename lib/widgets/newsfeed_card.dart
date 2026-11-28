
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_font.dart';
import '../constants.dart';

class NewsFeedCard extends StatelessWidget {
  final String userName;
  final String profileImage;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? postImage;

  const NewsFeedCard({
    super.key,
    required this.userName,
    required this.profileImage,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.postImage,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 22.r,
                  backgroundImage: AssetImage(profileImage),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFont(
                        text: userName,
                        fontSize: 15.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      CustomFont(
                        text: date,
                        fontSize: 12.sp,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: Colors.grey),
              ],
            ),

            SizedBox(height: 12.h),

            CustomFont(
              text: postContent,
              fontSize: 14.sp,
              color: Colors.black,
            ),

            if (postImage != null) ...[
              SizedBox(height: 10.h),
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image.asset(
                  postImage!,
                  width: double.infinity,
                  height: 220.h,
                  fit: BoxFit.cover,
                ),
              ),
            ],

            SizedBox(height: 12.h),

            Row(
              children: [
                Icon(Icons.thumb_up, color: FB_PRIMARY, size: 18.sp),
                SizedBox(width: 5.w),
                CustomFont(
                  text: '$numOfLikes',
                  fontSize: 12.sp,
                  color: Colors.grey,
                ),
              ],
            ),

            Divider(height: 20.h),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(Icons.thumb_up_outlined, 'Like'),
                _buildActionButton(Icons.comment_outlined, 'Comment'),
                _buildActionButton(Icons.share_outlined, 'Share'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 18.sp, color: Colors.grey),
        SizedBox(width: 5.w),
        CustomFont(
          text: label,
          fontSize: 12.sp,
          color: Colors.grey,
        ),
      ],
    );
  }
}
