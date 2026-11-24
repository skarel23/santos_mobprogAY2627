import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = [
      {
        'userName': 'Karel Alwina Santos',
        'postContent':
            'Testing out ListView.builder for Lab Activity 2A in Mobile Programming!',
        'numOfLikes': 142,
        'date': 'November 24',
        'hasImage': true,
        'imageUrl': 'https://picsum.photos/seed/flutter1/600/350',
      },
      {
        'userName': 'Ma. Roselyn Angela Sapno',
        'postContent':
            'Sprint planning done! Ready to polish our UI components this week.',
        'numOfLikes': 98,
        'date': 'November 23',
        'hasImage': false,
      },
      {
        'userName': 'Khloe Balallo',
        'postContent':
            'Dark mode color palettes and clean typography always hit different.',
        'numOfLikes': 215,
        'date': 'November 22',
        'hasImage': true,
        'imageUrl': 'https://picsum.photos/seed/design2/600/350',
      },
      {
        'userName': 'Anne Camille Umali',
        'postContent':
            'Documentation check complete! Good luck on everyone’s lab defense.',
        'numOfLikes': 87,
        'date': 'November 21',
        'hasImage': false,
      },
      {
        'userName': 'Roselle Garcera',
        'postContent':
            'Late-night debugging session fueled by iced coffee and Flutter hot reload.',
        'numOfLikes': 164,
        'date': 'November 20',
        'hasImage': true,
        'imageUrl': 'https://picsum.photos/seed/coffee3/600/350',
      },
      {
        'userName': 'Cyrus Robles',
        'postContent': 'Kamusta everyone! Keep pushing your commits regularly.',
        'numOfLikes': 120,
        'date': 'November 19',
        'hasImage': false,
      },
      {
        'userName': 'Roben Juanatas',
        'postContent': 'Kicking off the holiday season with ICpEP-NCR!',
        'numOfLikes': 250,
        'date': 'November 18',
        'hasImage': true,
        'imageUrl': 'https://picsum.photos/seed/holiday4/600/350',
      },
      {
        'userName': 'Andyline Benitez',
        'postContent':
            'Refactoring repetitive widgets into reusable components saves so much time.',
        'numOfLikes': 76,
        'date': 'November 17',
        'hasImage': false,
      },
      {
        'userName': 'NU Manila CCIT',
        'postContent':
            'Reminder: Submit your Mobile Programming Lab 2A repository links on time.',
        'numOfLikes': 310,
        'date': 'November 16',
        'hasImage': true,
        'imageUrl': 'https://picsum.photos/seed/campus5/600/350',
      },
      {
        'userName': 'Rel Devlog',
        'postContent':
            'Milestone unlocked: 10 dynamic newsfeed cards and 20 scrollable notifications live!',
        'numOfLikes': 189,
        'date': 'November 15',
        'hasImage': false,
      },
    ];

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return NewsFeedCard(
          userName: post['userName'] as String,
          postContent: post['postContent'] as String,
          numOfLikes: post['numOfLikes'] as int,
          date: post['date'] as String,
          hasImage: post['hasImage'] as bool,
          imageUrl: post['imageUrl'] as String?,
        );
      },
    );
  }
}
