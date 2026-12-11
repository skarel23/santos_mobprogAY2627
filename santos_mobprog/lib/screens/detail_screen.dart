import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_font.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likesCount;

  @override
  void initState() {
    super.initState();
    _likesCount = widget.numOfLikes;
  }

  ImageProvider? _getImageProvider(String path) {
    if (path.trim().isEmpty) {
      return null;
    }
    if (path.startsWith('http')) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  Widget _buildDetailImage() {
    final String path = widget.imageUrl.trim();
    if (path.isEmpty) {
      return const SizedBox.shrink();
    }

    if (path.startsWith('http')) {
      return Image.network(
        path,
        width: double.infinity,
        height: ScreenUtil().setHeight(250),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          width: double.infinity,
          height: ScreenUtil().setHeight(250),
          color: Colors.grey[200],
          child: const Icon(Icons.broken_image, color: Colors.grey),
        ),
      );
    }

    return Image.asset(
      path,
      width: double.infinity,
      height: ScreenUtil().setHeight(250),
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        width: double.infinity,
        height: ScreenUtil().setHeight(250),
        color: Colors.grey[200],
        child: const Icon(Icons.broken_image, color: Colors.grey),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ImageProvider? avatarImage = _getImageProvider(
      widget.profileImageUrl,
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: FB_DARK_PRIMARY,
        foregroundColor: Colors.white,
        title: CustomFont(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(18),
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(ScreenUtil().setSp(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(25),
                    backgroundColor: Colors.grey[300],
                    backgroundImage: avatarImage,
                    child: avatarImage == null
                        ? Icon(
                            Icons.person,
                            color: Colors.grey[700],
                            size: ScreenUtil().setSp(25),
                          )
                        : null,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(12)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFont(
                        text: widget.userName,
                        fontSize: ScreenUtil().setSp(18),
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                      Row(
                        children: [
                          CustomFont(
                            text: widget.date,
                            fontSize: ScreenUtil().setSp(14),
                            color: Colors.grey,
                          ),
                          SizedBox(width: ScreenUtil().setWidth(5)),
                          Icon(
                            Icons.public,
                            color: Colors.grey,
                            size: ScreenUtil().setSp(16),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(20)),
              CustomFont(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(16),
                color: Colors.black,
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              _buildDetailImage(),
              SizedBox(height: ScreenUtil().setHeight(20)),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _likesCount++;
                      });
                    },
                    icon: const Icon(Icons.thumb_up, color: FB_DARK_PRIMARY),
                    label: CustomFont(
                      text: _likesCount.toString(),
                      fontSize: ScreenUtil().setSp(14),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.comment, color: FB_DARK_PRIMARY),
                    label: CustomFont(
                      text: 'Comment',
                      fontSize: ScreenUtil().setSp(14),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.redo, color: FB_DARK_PRIMARY),
                    label: CustomFont(
                      text: 'Share',
                      fontSize: ScreenUtil().setSp(14),
                      color: FB_DARK_PRIMARY,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
