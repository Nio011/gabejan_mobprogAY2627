
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_font.dart';
import '../constants.dart';

class PostCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imageUrl;
  final String? profileImageUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.imageUrl,
    this.profileImageUrl,
  });

  // PROFILE IMAGE
  Widget _profileAvatar({double radius = 18}) {
    ImageProvider? image;

    if (profileImageUrl != null && profileImageUrl!.isNotEmpty) {
      image = profileImageUrl!.startsWith('http')
          ? NetworkImage(profileImageUrl!)
          : AssetImage(profileImageUrl!);
    }

    return CircleAvatar(
      radius: radius.r,
      backgroundColor: Colors.grey.shade300,
      backgroundImage: image,
      child: image == null
          ? Icon(Icons.person, size: radius.r)
          : null,
    );
  }

  // POST IMAGE
  Widget _buildImage(String? path) {
    if (path == null || path.isEmpty) {
      return const SizedBox.shrink();
    }

    final bool isNetwork = path.startsWith('http');

    return ClipRRect(
      borderRadius: BorderRadius.circular(5.r),
      child: isNetwork
          ? Image.network(
              path,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return _imageError();
              },
            )
          : Image.asset(
              path,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return _imageError();
              },
            ),
    );
  }

  Widget _imageError() {
    return Container(
      height: 180.h,
      width: double.infinity,
      color: Colors.grey.shade200,
      child: const Icon(
        Icons.broken_image,
        color: Colors.grey,
      ),
    );
  }

  // POST ACTION BUTTON
  Widget _buildActionButton(IconData icon, String label) {
    return Expanded(
      child: InkWell(
        onTap: () {},
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 17.sp,
                color: Colors.grey.shade700,
              ),
              SizedBox(width: 5.w),
              Flexible(
                child: CustomFont(
                  text: label,
                  fontSize: 11.sp,
                  color: Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 5.h,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F4FA),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // HEADER
            Row(
              children: [
                _profileAvatar(radius: 19),

                SizedBox(width: 8.w),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFont(
                        text: userName,
                        fontSize: 13.sp,
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),

                      SizedBox(height: 2.h),

                      Row(
                        children: [
                          CustomFont(
                            text: date,
                            fontSize: 10.sp,
                            color: Colors.grey,
                          ),
                          SizedBox(width: 4.w),
                          Icon(
                            Icons.public,
                            size: 11.sp,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Icon(
                  Icons.more_horiz,
                  size: 20.sp,
                  color: Colors.grey.shade700,
                ),
              ],
            ),

            SizedBox(height: 10.h),

            // POST CONTENT
            CustomFont(
              text: postContent,
              fontSize: 12.sp,
              color: Colors.black,
            ),

            // POST IMAGE
            if (imageUrl != null && imageUrl!.isNotEmpty) ...[
              SizedBox(height: 10.h),
              _buildImage(imageUrl),
            ],

            SizedBox(height: 10.h),

            // LIKES
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(3.r),
                  decoration: const BoxDecoration(
                    color: FB_PRIMARY,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.thumb_up,
                    size: 10.sp,
                    color: Colors.white,
                  ),
                ),

                SizedBox(width: 5.w),

                CustomFont(
                  text: '$numOfLikes',
                  fontSize: 11.sp,
                  color: Colors.grey.shade700,
                ),
              ],
            ),

            Divider(
              height: 16.h,
              thickness: 0.5,
              color: Colors.grey.shade300,
            ),

            // LIKE, COMMENT, SHARE
            Row(
              children: [
                _buildActionButton(
                  Icons.thumb_up_outlined,
                  'Like',
                ),
                _buildActionButton(
                  Icons.comment_outlined,
                  'Comment',
                ),
                _buildActionButton(
                  Icons.share_outlined,
                  'Share',
                ),
              ],
            ),

            Divider(
              height: 14.h,
              thickness: 0.5,
              color: Colors.grey.shade300,
            ),

            // COMMENT INPUT
            Row(
              children: [
                _profileAvatar(radius: 14),

                SizedBox(width: 8.w),

                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 9.h,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDEAF1),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: CustomFont(
                      text: 'Write a comment...',
                      fontSize: 10.sp,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 8.h),

            // VIEW COMMENTS
            Padding(
              padding: EdgeInsets.only(left: 2.w),
              child: CustomFont(
                text: 'View comments',
                fontSize: 10.sp,
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
