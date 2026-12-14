import 'package:material_ui/material_ui.dart';
import '../widgets/custom_info.dart' as notif;

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // List of 10 Notifications
    final List<Map<String, String>> notifications = [

      {
        'name': 'Blobbie',
        'profileImage': 'assets/images/profiles/blob.jpg',
        'post': 'your photo.',
        'description': 'Liked your post.',
        'time': '30 min ago',
      },

      {
        'name': 'Blobbie',
        'profileImage': 'assets/images/profiles/blob.jpg',
        'post': 'your post.',
        'description': 'Commented on',
        'time': '2h ago',
      },

      {
        'name': 'Gehleeyaaa',
        'profileImage': 'assets/images/profiles/gehlee.jpg',
        'post': 'your photo.',
        'description': 'Shared',
        'time': '3h ago',
      },

      {
        'name': 'Shane Hollander',
        'profileImage': 'assets/images/profiles/hudson.jpg',
        'post': 'your post.',
        'description': 'Reacted to',
        'time': '3h ago',
      },

      {
        'name': 'Kio Batumbakal',
        'profileImage': 'assets/images/profiles/keonheo.jpg',
        'post': 'your comment.',
        'description': 'Mentioned you in',
        'time': '5h ago',
      },

      {
        'name': 'Monki',
        'profileImage': 'assets/images/profiles/monkey.jpg',
        'post': 'your photo.',
        'description': 'Liked',
        'time': '6h ago',
      },

      {
        'name': 'Kio Batumbakal',
        'profileImage': 'assets/images/profiles/keonheo.jpg',
        'post': 'your post.',
        'description': 'Commented on',
        'time': '8h ago',
      },

      {
        'name': 'Jeo Ong',
        'profileImage': 'assets/images/profiles/Jeo.jpg',
        'post': 'your photo.',
        'description': 'Shared',
        'time': '2d ago',
      },

      {
        'name': 'Jeo Ong',
        'profileImage': 'assets/images/profiles/Jeo.jpg',
        'post': 'your post.',
        'description': 'Reacted to',
        'time': '2d ago',
      },

      {
        'name': 'Gehleeyaaa',
        'profileImage': 'assets/images/profiles/gehlee.jpg',
        'post': 'your post.',
        'description': 'Mentioned you in',
        'time': '3d ago',
      },
    ];

    // Display all 10 Notifications
    return ListView.builder(
      itemCount: notifications.length,

      itemBuilder: (context, index) {
        return Column(
          children: [

           notif.CustomInformation(
              name: notifications[index]['name']!,
              profileImageUrl: notifications[index]['profileImage']!,
              post: notifications[index]['post']!,
              description: notifications[index]['description']!,
              date: notifications[index]['time']!,
              numOfLikes: 0,
            ),

            const Divider(),
          ],
        );
      },
    );
  }
}
