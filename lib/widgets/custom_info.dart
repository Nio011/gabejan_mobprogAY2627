
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_font.dart';

class Notification extends StatelessWidget {
  final String name;
  final String profileImage;
  final String post;
  final String description;
  final String time;

  const Notification({
    super.key,
    required this.name,
    required this.profileImage,
    required this.post,
    required this.description,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 25.r,
            backgroundImage: AssetImage(profileImage),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomFont(
                  text: name,
                  fontSize: 14.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(height: 3.h),
                CustomFont(
                  text: '$description $post',
                  fontSize: 13.sp,
                  color: Colors.black,
                ),
                SizedBox(height: 4.h),
                CustomFont(
                  text: time,
                  fontSize: 11.sp,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz, color: Colors.grey),
        ],
      ),
    );
  }
}


class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Icon? icon;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    ImageProvider? image;

    if (imageUrl != null && imageUrl!.isNotEmpty) {
      image = imageUrl!.startsWith('http')
          ? NetworkImage(imageUrl!)
          : AssetImage(imageUrl!);
    }

    return ListTile(
      leading: image != null
          ? CircleAvatar(
              radius: 25.r,
              backgroundImage: image,
            )
          : icon ?? const Icon(Icons.info_outline),
      title: CustomFont(
        text: name,
        fontSize: 14.sp,
        color: Colors.black,
        fontWeight: FontWeight.bold,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomFont(
            text: post,
            fontSize: 13.sp,
            color: Colors.black,
          ),
          CustomFont(
            text: description,
            fontSize: 12.sp,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}

