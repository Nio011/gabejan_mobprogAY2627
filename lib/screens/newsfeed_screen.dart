
import 'package:material_ui/material_ui.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // List of 10 Posts
    final List<Map<String, dynamic>> posts = [

      {
        'userName': 'Blobbie',
        'profileImage': 'assets/images/profiles/blob.jpg',
        'postContent': 'hindi porket isda ako ay hindi na ako makakain ng baboy',
        'date': 'November 20',
        'numOfLikes': 120,
        'postImage': null,
      },

      {
        'userName': 'Cattie',
        'profileImage': 'assets/images/profiles/cat.jpg',
        'postContent': 'look at my bibi!',
        'date': 'November 21',
        'numOfLikes': 250,
        'postImage': 'assets/images/posts/post1.jpg',
      },

      {
        'userName': 'Xien Xao Peng',
        'profileImage': 'assets/images/profiles/chinese.jpg',
        'postContent': 'No rizz but has skillz',
        'date': 'November 22',
        'numOfLikes': 85,
        'postImage': 'assets/images/posts/post4.jpg',
      },

      {
        'userName': 'Kio Batumbakal',
        'profileImage': 'assets/images/profiles/keonheo.jpg',
        'postContent': 'idol ko si Allen, kalbo.',
        'date': 'November 23',
        'numOfLikes': 310,
        'postImage': 'assets/images/posts/post3.jpg',
      },

      {
        'userName': 'Jeo Ong',
        'profileImage': 'assets/images/profiles/Jeo.jpg',
        'postContent': 'pano ba maging seagull na yan ha?',
        'date': 'November 24',
        'numOfLikes': 95,
        'postImage': null,
      },

      {
        'userName': 'Gehleeyaaa',
        'profileImage': 'assets/images/profiles/gehlee.jpg',
        'postContent': 'I really like seagulls!!.',
        'date': 'November 24',
        'numOfLikes': 180,
        'postImage': null,
      },

      {
        'userName': 'Ilya Rozanov',
        'profileImage': 'assets/images/profiles/ilya.jpg',
        'postContent': 'Cravings: Lumpiang Sariwa mo.',
        'date': 'November 27',
        'numOfLikes': 140,
        'postImage': null,
      },

      {
        'userName': 'Shane Hollander ',
        'profileImage': 'assets/images/profiles/hudson.jpg',
        'postContent': 'Fridays w lumpiang sariwa are the best.',
        'date': 'November 27',
        'numOfLikes': 420,
        'postImage': 'assets/images/posts/post5.jpg',
      },

      {
        'userName': 'Monki',
        'profileImage': 'assets/images/profiles/monkey.jpg',
        'postContent': 'Closer, closer ~.',
        'date': 'November 28',
        'numOfLikes': 200,
        'postImage': null,
      },

      {
        'userName': 'Tony Stark',
        'profileImage': 'assets/images/profiles/Ironman.jpg',
        'postContent': 'Fitcheck',
        'date': 'November 29',
        'numOfLikes': 350,
        'postImage': 'assets/images/posts/post2.jpg',
      },
    ];

    // Display all 10 Posts
    return ListView.builder(
      itemCount: posts.length,

      itemBuilder: (context, index) {
        return NewsFeedCard(
          userName: posts[index]['userName'],
          profileImage: posts[index]['profileImage'],
          postContent: posts[index]['postContent'],
          date: posts[index]['date'],
          numOfLikes: posts[index]['numOfLikes'],
          postImage: posts[index]['postImage'],
        );
      },
    );
  }
}
