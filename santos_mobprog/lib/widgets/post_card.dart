import '../screens/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_font.dart';

class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imageUrl;
  final String? profileImageUrl;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    this.hasImage = false,
    required this.date,
    this.imageUrl,
    this.profileImageUrl,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  late int _likesCount;

  @override
  void initState() {
    super.initState();
    _likesCount = widget.numOfLikes;
  }

  ImageProvider? _getProfileImage(String? path) {
    if (path == null || path.trim().isEmpty) {
      return null;
    }
    if (path.startsWith('http')) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  Widget _buildPostImage() {
    final String path = widget.imageUrl?.trim() ?? '';

    if (!widget.hasImage && path.isEmpty) {
      return SizedBox(height: ScreenUtil().setHeight(1));
    }

    if (path.isEmpty) {
      return Container(
        width: double.infinity,
        height: ScreenUtil().setHeight(200),
        color: Colors.grey[200],
        child: Icon(
          Icons.image_not_supported,
          size: ScreenUtil().setSp(40),
          color: Colors.grey,
        ),
      );
    }

    if (path.startsWith('http')) {
      return Image.network(
        path,
        width: double.infinity,
        height: ScreenUtil().setHeight(200),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          width: double.infinity,
          height: ScreenUtil().setHeight(200),
          color: Colors.grey[200],
          child: const Icon(Icons.broken_image, color: Colors.grey),
        ),
      );
    }

    return Image.asset(
      path,
      width: double.infinity,
      height: ScreenUtil().setHeight(200),
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        width: double.infinity,
        height: ScreenUtil().setHeight(200),
        color: Colors.grey[200],
        child: const Icon(Icons.broken_image, color: Colors.grey),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ImageProvider? avatarImage = _getProfileImage(widget.profileImageUrl);

    return Card(
      margin: EdgeInsets.all(ScreenUtil().setSp(10)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: widget.userName,
                postContent: widget.postContent,
                date: widget.date,
                numOfLikes: _likesCount,
                imageUrl: widget.imageUrl ?? '',
                profileImageUrl: widget.profileImageUrl ?? '',
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(ScreenUtil().setSp(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(20),
                    backgroundColor: Colors.grey[300],
                    backgroundImage: avatarImage,
                    child: avatarImage == null
                        ? Icon(
                            Icons.person,
                            color: Colors.grey[700],
                            size: ScreenUtil().setSp(20),
                          )
                        : null,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFont(
                        text: widget.userName,
                        fontSize: ScreenUtil().setSp(15),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CustomFont(
                            text: widget.date,
                            fontSize: ScreenUtil().setSp(12),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(3)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(15),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              CustomFont(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(5)),
              _buildPostImage(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _ActionButton(
                    icon: Icons.thumb_up,
                    label: _likesCount.toString(),
                    onPressed: () {
                      setState(() {
                        _likesCount++;
                      });
                      debugPrint('Liked');
                    },
                  ),
                  _ActionButton(
                    icon: Icons.comment,
                    label: 'Comment',
                    onPressed: () {},
                  ),
                  _ActionButton(
                    icon: Icons.redo,
                    label: 'Share',
                    onPressed: () {},
                  ),
                ],
              ),
              Row(
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(14),
                    backgroundColor: Colors.grey[300],
                    backgroundImage: avatarImage,
                    child: avatarImage == null
                        ? Icon(
                            Icons.person,
                            color: Colors.grey[700],
                            size: ScreenUtil().setSp(14),
                          )
                        : null,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.fromLTRB(
                        ScreenUtil().setSp(10),
                        0,
                        0,
                        0,
                      ),
                      alignment: Alignment.centerLeft,
                      height: ScreenUtil().setHeight(35),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.all(
                          Radius.circular(ScreenUtil().setSp(10)),
                        ),
                      ),
                      child: CustomFont(
                        text: 'Write a comment...',
                        fontSize: ScreenUtil().setSp(11),
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomFont(
                text: 'View comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: FB_DARK_PRIMARY),
      label: CustomFont(
        text: label,
        fontSize: ScreenUtil().setSp(12),
        color: FB_DARK_PRIMARY,
      ),
    );
  }
}
