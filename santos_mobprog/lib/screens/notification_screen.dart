import '../widgets/custom_info.dart' as notif;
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
      'name': 'Galicia',
      'post': 'Sprint Update',
      'description': 'Liked your post on the newsfeed.',
      'imageUrl': 'https://picsum.photos/id/1005/200/200',
    },
    {
      'name': 'Rachel',
      'post': 'UI Mockup',
      'description': 'Commented: "Love the new color palette!"',
      'imageUrl': 'https://picsum.photos/id/1011/200/200',
    },
    {
      'name': 'AC',
      'post': 'Lab 2A Docs',
      'description': 'Mentioned you in a comment.',
      'imageUrl': '',
    },
    {
      'name': 'Jhecee',
      'post': 'Flutter Hot Reload',
      'description': 'Shared your post to their timeline.',
      'imageUrl': 'https://picsum.photos/id/1012/200/200',
    },
    {
      'name': 'Angeline',
      'post': 'Kamusta',
      'description': 'Reacted to your recent status update.',
      'imageUrl': 'https://picsum.photos/id/1027/200/200',
    },
    {
      'name': 'Deo',
      'post': 'ICpEP-NCR Event',
      'description': 'Invited you to an upcoming tech talk.',
      'imageUrl': '',
    },
    {
      'name': 'Khloe',
      'post': 'Widget Refactor',
      'description': 'Liked your comment on their post.',
      'imageUrl': 'https://picsum.photos/id/1062/200/200',
    },
    {
      'name': 'NU Manila CCIT',
      'post': 'Lab Reminder',
      'description': 'Posted a new announcement in your group.',
      'imageUrl': 'assets/images/NUCCITLogo_Black.png',
    },
    {
      'name': 'Rel Devlog',
      'post': 'Build Milestone',
      'description': 'Tagged you in a project update.',
      'imageUrl': 'assets/images/owl.jpg',
    },
    {
      'name': 'Charles',
      'post': 'Short Film Teaser',
      'description': 'Commented: "Clean layout and smooth scroll!"',
      'imageUrl': 'https://picsum.photos/id/1074/200/200',
    },
    {
      'name': 'Dominic',
      'post': 'Campus Shoot',
      'description': 'Liked your photo post.',
      'imageUrl': 'https://picsum.photos/id/1084/200/200',
    },
    {
      'name': 'Roselyn',
      'post': 'Database Review',
      'description': 'Sent you a connection request.',
      'imageUrl': '',
    },
    {
      'name': 'Angela',
      'post': 'Study Group',
      'description': 'Replied to your thread.',
      'imageUrl': 'https://picsum.photos/id/237/200/200',
    },
    {
      'name': 'Erika',
      'post': 'Git Workflow',
      'description': 'Liked your post about branch management.',
      'imageUrl': 'https://picsum.photos/id/338/200/200',
    },
    {
      'name': 'Jaymie',
      'post': 'Design System',
      'description': 'Saved your post to their collection.',
      'imageUrl': 'https://picsum.photos/id/342/200/200',
    },
    {
      'name': 'Julianna',
      'post': 'Mobile Dev Tips',
      'description': 'Commented: "ListView.builder works great!"',
      'imageUrl': '',
    },
    {
      'name': 'Zaira',
      'post': 'Hackathon Prep',
      'description': 'Mentioned you in a team discussion.',
      'imageUrl': 'https://picsum.photos/id/433/200/200',
    },
    {
      'name': 'Princess',
      'post': 'Code Review',
      'description': 'Reacted with ❤️ to your update.',
      'imageUrl': 'https://picsum.photos/id/447/200/200',
    },
    {
      'name': 'Chinie',
      'post': 'UI/UX Showcase',
      'description': 'Followed your profile updates.',
      'imageUrl': 'https://picsum.photos/id/453/200/200',
    },
    {
      'name': 'Angelo',
      'post': 'Final Defense',
      'description': 'Liked your milestone post.',
      'imageUrl': 'https://picsum.photos/id/473/200/200',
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
          return notif.CustomInformation(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
            imageUrl: item['imageUrl'] ?? '',
          );
        },
      ),
    );
  }
}
