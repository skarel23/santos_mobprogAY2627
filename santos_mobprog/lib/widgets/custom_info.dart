import '../widgets/custom_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl = '',
    this.icon,
    this.atProfile = false,
  });

  final String name;
  final String post;
  final String description;
  final String imageUrl;
  final Widget? icon;
  final bool atProfile;

  Widget _buildLeadingVisual() {
    final String path = imageUrl.trim();

    if (path.isNotEmpty) {
      final ImageProvider imageProvider = path.startsWith('http')
          ? NetworkImage(path)
          : AssetImage(path) as ImageProvider;

      return CircleAvatar(
        radius: ScreenUtil().setSp(25),
        backgroundColor: Colors.grey[200],
        backgroundImage: imageProvider,
        onBackgroundImageError: (_, __) {},
      );
    }

    if (icon != null) {
      return SizedBox(
        width: ScreenUtil().setSp(50),
        height: ScreenUtil().setSp(50),
        child: Center(child: icon),
      );
    }

    // Fallback when imageUrl is empty and no custom icon is passed
    return Icon(Icons.person, size: ScreenUtil().setSp(50));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          _buildLeadingVisual(),
          SizedBox(width: ScreenUtil().setWidth(10)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomFont(
                  text: name,
                  fontSize: ScreenUtil().setSp(20),
                  color: Colors.black,
                  fontWeight: FontWeight.w800,
                ),
                CustomFont(
                  text: atProfile ? post : 'Posted: $post',
                  fontSize: ScreenUtil().setSp(13),
                  color: Colors.black,
                ),
                CustomFont(
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
