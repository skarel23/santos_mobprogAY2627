import '../widgets/notification.dart' as notif;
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
      'name': 'Ma. Roselyn Angela Sapno',
      'post': 'Sprint Update',
      'description': 'Liked your post on the newsfeed.',
    },
    {
      'name': 'Khloe Balallo',
      'post': 'UI Mockup',
      'description': 'Commented: "Love the new color palette!"',
    },
    {
      'name': 'Anne Camille Umali',
      'post': 'Lab 2A Docs',
      'description': 'Mentioned you in a comment.',
    },
    {
      'name': 'Roselle Garcera',
      'post': 'Flutter Hot Reload',
      'description': 'Shared your post to their timeline.',
    },
    {
      'name': 'Cyrus Robles',
      'post': 'Kamusta',
      'description': 'Reacted to your recent status update.',
    },
    {
      'name': 'Roben Juanatas',
      'post': 'ICpEP-NCR Event',
      'description': 'Invited you to an upcoming tech talk.',
    },
    {
      'name': 'Andyline Benitez',
      'post': 'Widget Refactor',
      'description': 'Liked your comment on their post.',
    },
    {
      'name': 'NU Manila CCIT',
      'post': 'Lab Reminder',
      'description': 'Posted a new announcement in your group.',
    },
    {
      'name': 'Rel Devlog',
      'post': 'Build Milestone',
      'description': 'Tagged you in a project update.',
    },
    {
      'name': 'Mico Santos',
      'post': 'Short Film Teaser',
      'description': 'Commented: "Clean layout and smooth scroll!"',
    },
    {
      'name': 'Steph Reyes',
      'post': 'Campus Shoot',
      'description': 'Liked your photo post.',
    },
    {
      'name': 'Owi Cruz',
      'post': 'Database Review',
      'description': 'Sent you a connection request.',
    },
    {
      'name': 'Sofia Mendoza',
      'post': 'Study Group',
      'description': 'Replied to your thread.',
    },
    {
      'name': 'Liam Navarro',
      'post': 'Git Workflow',
      'description': 'Liked your post about branch management.',
    },
    {
      'name': 'Chloe Villanueva',
      'post': 'Design System',
      'description': 'Saved your post to their collection.',
    },
    {
      'name': 'Ethan Morales',
      'post': 'Mobile Dev Tips',
      'description': 'Commented: "ListView.builder works great!"',
    },
    {
      'name': 'Hannah Lim',
      'post': 'Hackathon Prep',
      'description': 'Mentioned you in a team discussion.',
    },
    {
      'name': 'Noah Bautista',
      'post': 'Code Review',
      'description': 'Reacted with ❤️ to your update.',
    },
    {
      'name': 'Maya Torres',
      'post': 'UI/UX Showcase',
      'description': 'Followed your profile updates.',
    },
    {
      'name': 'Lucas Garcia',
      'post': 'Final Defense',
      'description': 'Liked your milestone post.',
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
          return notif.Notification(
            name: item['name']!,
            post: item['post']!,
            description: item['description']!,
          );
        },
      ),
    );
  }
}
