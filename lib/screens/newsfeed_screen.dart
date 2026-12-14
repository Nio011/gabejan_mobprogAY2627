import 'package:material_ui/material_ui.dart';
import '../widgets/post_card.dart';
 
class Post {
  const Post({
    required this.userName,
    required this.content,
    required this.date,
    this.likes = 0,
    this.postImage,
    this.profileImage,
  });
 
  final String userName;
  final String content;
  final String date;
  final int likes;
  final String? postImage;
  final String? profileImage;
}
 
class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});
 
 //List of 10 Posts
static const List<Post> _posts = [
      Post(
        userName: 'Blobbie',
        content: 'hindi porket isda ako ay hindi na ako makakain ng baboy',
        date: 'November 20',
        likes: 120,
        profileImage: 'assets/images/profiles/blob.jpg',
      ),
      Post(
        userName: 'Cattie',
        content: 'look at my bibi!',
        date: 'November 21',
        likes: 250,
        postImage: 'assets/images/posts/post1.jpg',
        profileImage: 'assets/images/profiles/cat.jpg',
      ),
      Post(
        userName: 'Xien Xao Peng',
        content: 'No rizz but has skillz',
        date: 'November 22',
        likes: 85,
        postImage: 'assets/images/posts/post4.jpg',
        profileImage: 'assets/images/profiles/chinese.jpg',
      ),
      Post(
        userName: 'Kio Batumbakal',
        content: 'idol ko si Allen, kalbo.',
        date: 'November 23',
        likes: 310,
        postImage: 'assets/images/posts/post3.jpg',
        profileImage: 'assets/images/profiles/keonheo.jpg',
      ),
      Post(
        userName: 'Jeo Ong',
        content: 'pano ba maging seagull na yan ha?',
        date: 'November 24',
        likes: 95,
        profileImage: 'assets/images/profiles/Jeo.jpg',
      ),
      Post(
        userName: 'Gehleeyaaa',
        content: 'I really like seagulls!!.',
        date: 'November 24',
        likes: 180,
        profileImage: 'assets/images/profiles/gehlee.jpg',
      ),
      Post(
        userName: 'Ilya Rozanov',
        content: 'Cravings: Lumpiang Sariwa mo.',
        date: 'November 27',
        likes: 140,
        profileImage: 'assets/images/profiles/ilya.jpg',
      ),
      Post(
        userName: 'Shane Hollander ',
        content: 'Fridays w lumpiang sariwa are the best.',
        date: 'November 27',
        likes: 420,
        postImage: 'assets/images/posts/post5.jpg',
        profileImage: 'assets/images/profiles/hudson.jpg',
      ),
      Post(
        userName: 'Monki',
        content: 'Closer, closer ~.',
        date: 'November 28',
        likes: 200,
        profileImage: 'assets/images/profiles/monkey.jpg',
      ),
      Post(
        userName: 'Tony Stark',
        content: 'Fitcheck',
        date: 'November 29',
        likes: 350,
        postImage: 'assets/images/posts/post2.jpg',
        profileImage: 'assets/images/profiles/Ironman.jpg',
      ),
    ];
 
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final p = _posts[index];
        return NewsFeedCard(
          userName: p.userName,
          postContent: p.content,
          date: p.date,
          numOfLikes: p.likes,
          postImage: p.postImage,
          profileImage: p.profileImage,
        );
      },
    );
  }
}