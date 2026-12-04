import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = [
      {
        'userName': 'Honey Bench Alcantara',
        'postContent': 'Testing out ListView',
        'numOfLikes': 143,
        'date': 'November 24',
        'hasImage': true,
        'imageUrl': 'https://picsum.photos/seed/flutter1/600/350',
        'profileImageUrl': 'https://picsum.photos/seed/avatar1/150',
      },
      {
        'userName': 'Galicia',
        'postContent':
            'Sprint planning done! Now onto the next set of features for our app.',
        'numOfLikes': 98,
        'date': 'November 23',
        'hasImage': false,
        'profileImageUrl': 'https://picsum.photos/seed/avatar2/150',
      },
      {
        'userName': 'Rachel',
        'postContent':
            'Dark mode color palettes and clean typography always hit different.',
        'numOfLikes': 215,
        'date': 'November 22',
        'hasImage': true,
        'imageUrl': 'https://picsum.photos/seed/design2/600/350',
        'profileImageUrl': '', // Empty fallback avatar
      },
      {
        'userName': 'AC',
        'postContent':
            'Documentation check complete! All API endpoints are now well-documented for the team.',
        'numOfLikes': 87,
        'date': 'November 21',
        'hasImage': false,
        'profileImageUrl': 'https://picsum.photos/seed/avatar4/150',
      },
      {
        'userName': 'Jhecee',
        'postContent':
            'Late-night debugging session fueled by iced coffee and Flutter hot reload.',
        'numOfLikes': 164,
        'date': 'November 20',
        'hasImage': true,
        'imageUrl': 'https://picsum.photos/seed/coffee3/600/350',
        'profileImageUrl': 'https://picsum.photos/seed/avatar5/150',
      },
      {
        'userName': 'Angeline',
        'postContent': 'Kamusta everyone! Keep pushing your commits regularly.',
        'numOfLikes': 120,
        'date': 'November 19',
        'hasImage': false,
        'profileImageUrl': '', // Empty fallback avatar
      },
      {
        'userName': 'Deo',
        'postContent': 'Kicking off the holiday season with ICpEP-NCR!',
        'numOfLikes': 250,
        'date': 'November 18',
        'hasImage': true,
        'imageUrl': 'https://picsum.photos/seed/holiday4/600/350',
        'profileImageUrl': 'https://picsum.photos/seed/avatar7/150',
      },
      {
        'userName': 'Khloe',
        'postContent':
            'Refactoring repetitive widgets into reusable components saves so much time.',
        'numOfLikes': 76,
        'date': 'November 17',
        'hasImage': false,
        'profileImageUrl': 'https://picsum.photos/seed/avatar8/150',
      },
      {
        'userName': 'NU Manila CCIT',
        'postContent':
            'Reminder: Submit your Mobile Programming Lab 2A repository links on time.',
        'numOfLikes': 310,
        'date': 'November 16',
        'hasImage': true,
        'imageUrl': 'assets/images/NUCCITLogo_Black.png', // Asset image
        'profileImageUrl': 'assets/images/NUCCITLogo_Black.png',
      },
      {
        'userName': 'Rel Devlog',
        'postContent':
            'Milestone unlocked: 10 dynamic newsfeed cards and 20 scrollable notifications live!',
        'numOfLikes': 189,
        'date': 'November 15',
        'hasImage': true,
        'imageUrl': 'assets/images/owl.jpg', // Asset image
        'profileImageUrl': '', // Empty fallback avatar
      },
    ];

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostCard(
          userName: post['userName'] as String,
          postContent: post['postContent'] as String,
          numOfLikes: post['numOfLikes'] as int,
          date: post['date'] as String,
          hasImage: post['hasImage'] as bool,
          imageUrl: post['imageUrl'] as String?,
          profileImageUrl: post['profileImageUrl'] as String?,
        );
      },
    );
  }
}
