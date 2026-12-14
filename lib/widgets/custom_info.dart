import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../screens/detail_screen.dart';
import 'custom_text.dart';
 
class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.date = '',
    this.numOfLikes = 0,
    this.profileImage,
    this.postImage,
    this.icon = Icons.person,
    this.atProfile = false,
  });
 
  final String name;
  final String post;
  final String description;
  final String date;
  final int numOfLikes;
  final String? profileImage;
  final String? postImage;
  final IconData icon;
  final bool atProfile;
 
  void _openDetail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailScreen(
          userName: name,
          postContent: description,
          date: date,
          numOfLikes: numOfLikes,
          postImage: postImage,
          profileImage: profileImage,
        ),
      ),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: atProfile ? null : () => _openDetail(context),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Row(
          children: [
            AssetAvatar(
              path: profileImage,
              radius: ScreenUtil().setSp(25),
              icon: icon,
            ),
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
                    color: Colors.grey,
                    fontStyle: FontStyle.italic,
                  ),
                  if (date.isNotEmpty) ...[
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    CustomText(
                      text: date,
                      fontSize: ScreenUtil().setSp(12),
                      color: Colors.grey,
                    ),
                  ],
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