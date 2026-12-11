import '../widgets/custom_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final notifications = const [
    {
      'name': 'Gel',
      'post': 'Sprint Update',
      'description': 'Liked your post on the newsfeed.',
      'imageUrl': 'https://picsum.photos/id/1005/200/200',
      'date': 'December 10',
      'numOfLikes': 12,
    },
    {
      'name': 'Peter',
      'post': 'UI Mockup',
      'description': 'Commented: "Love the new color palette!"',
      'imageUrl': 'https://picsum.photos/id/1011/200/200',
      'date': 'December 10',
      'numOfLikes': 8,
    },
    {
      'name': 'JM',
      'post': 'Lab 2A Docs',
      'description': 'Mentioned you in a comment.',
      'imageUrl': '',
      'date': 'December 9',
      'numOfLikes': 5,
    },
    {
      'name': 'Gambit',
      'post': 'Flutter Hot Reload',
      'description': 'Shared your post to their timeline.',
      'imageUrl': 'https://picsum.photos/id/1012/200/200',
      'date': 'December 9',
      'numOfLikes': 24,
    },
    {
      'name': 'Rogue',
      'post': 'Kamusta',
      'description': 'Reacted to your recent status update.',
      'imageUrl': 'https://picsum.photos/id/1027/200/200',
      'date': 'December 8',
      'numOfLikes': 19,
    },
    {
      'name': 'Andy',
      'post': 'ICpEP-NCR Event',
      'description': 'Invited you to an upcoming tech talk.',
      'imageUrl': '',
      'date': 'December 8',
      'numOfLikes': 31,
    },
    {
      'name': 'Cyclops',
      'post': 'Widget Refactor',
      'description': 'Liked your comment on their post.',
      'imageUrl': 'https://picsum.photos/id/1062/200/200',
      'date': 'December 7',
      'numOfLikes': 14,
    },
    {
      'name': 'NU Manila CCIT',
      'post': 'Lab Reminder',
      'description': 'Posted a new announcement in your group.',
      'imageUrl': 'assets/images/NUCCITLogo_Black.png',
      'date': 'December 7',
      'numOfLikes': 56,
    },
    {
      'name': 'Rel Devlog',
      'post': 'Build Milestone',
      'description': 'Tagged you in a project update.',
      'imageUrl': 'assets/images/owl.jpg',
      'date': 'December 6',
      'numOfLikes': 42,
    },
    {
      'name': 'Charles',
      'post': 'Short Film Teaser',
      'description': 'Commented: "Clean layout and smooth scroll!"',
      'imageUrl': 'https://picsum.photos/id/1074/200/200',
      'date': 'December 6',
      'numOfLikes': 17,
    },
    {
      'name': 'Francine',
      'post': 'Campus Shoot',
      'description': 'Liked your photo post.',
      'imageUrl': 'https://picsum.photos/id/1084/200/200',
      'date': 'December 5',
      'numOfLikes': 9,
    },
    {
      'name': 'Roselyn',
      'post': 'Database Review',
      'description': 'Sent you a connection request.',
      'imageUrl': '',
      'date': 'December 5',
      'numOfLikes': 3,
    },
    {
      'name': 'Angela',
      'post': 'Study Group',
      'description': 'Replied to your thread.',
      'imageUrl': 'https://picsum.photos/id/237/200/200',
      'date': 'December 4',
      'numOfLikes': 11,
    },
    {
      'name': 'Mark',
      'post': 'Git Workflow',
      'description': 'Liked your post about branch management.',
      'imageUrl': 'https://picsum.photos/id/338/200/200',
      'date': 'December 4',
      'numOfLikes': 15,
    },
    {
      'name': 'Honey',
      'post': 'Design System',
      'description': 'Saved your post to their collection.',
      'imageUrl': 'https://picsum.photos/id/342/200/200',
      'date': 'December 3',
      'numOfLikes': 20,
    },
    {
      'name': 'Mika',
      'post': 'Mobile Dev Tips',
      'description': 'Commented: "ListView.builder works great!"',
      'imageUrl': '',
      'date': 'December 3',
      'numOfLikes': 7,
    },
    {
      'name': 'Rel',
      'post': 'Hackathon Prep',
      'description': 'Mentioned you in a team discussion.',
      'imageUrl': 'https://picsum.photos/id/433/200/200',
      'date': 'December 2',
      'numOfLikes': 28,
    },
    {
      'name': 'Khloe',
      'post': 'Code Review',
      'description': 'Reacted with ❤️ to your update.',
      'imageUrl': 'https://picsum.photos/id/447/200/200',
      'date': 'December 2',
      'numOfLikes': 16,
    },
    {
      'name': 'AC',
      'post': 'UI/UX Showcase',
      'description': 'Followed your profile updates.',
      'imageUrl': 'https://picsum.photos/id/453/200/200',
      'date': 'December 1',
      'numOfLikes': 10,
    },
    {
      'name': 'Owi',
      'post': 'Final Defense',
      'description': 'Liked your milestone post.',
      'imageUrl': 'https://picsum.photos/id/473/200/200',
      'date': 'December 1',
      'numOfLikes': 35,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = notifications[index];
          final String img = (item['imageUrl'] as String?) ?? '';
          return CustomInformation(
            name: item['name'] as String,
            post: item['post'] as String,
            description: item['description'] as String,
            date: item['date'] as String,
            numOfLikes: item['numOfLikes'] as int,
            imageUrl: img,
            profileImageUrl: img,
          );
        },
      ),
    );
  }
}
