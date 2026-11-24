import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import '../widgets/custom_font.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  final List<String> _titles = const ['RelConnect', 'Notifications', 'Profile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: FB_DARK_PRIMARY,
        shadowColor: FB_TEXT_COLOR_WHITE,
        elevation: 2,
        title: CustomFont(
          text: _titles[_selectedIndex],
          fontSize: ScreenUtil().setSp(24),
          color: _selectedIndex == 0 ? FB_PRIMARY : FB_TEXT_COLOR_WHITE,
          fontFamily: _selectedIndex == 0 ? 'Klavika' : 'Frutiger',
          fontWeight: FontWeight.bold,
        ),
      ),
      body: PageView(
        controller: _pageController,
        children: <Widget>[
          const NewsFeedScreen(),
          const NotificationScreen(),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.account_circle,
                  size: ScreenUtil().setSp(80),
                  color: FB_PRIMARY,
                ),
                SizedBox(height: ScreenUtil().setHeight(10)),
                CustomFont(
                  text: 'Karel Alwina M. Santos',
                  fontSize: ScreenUtil().setSp(20),
                  color: FB_DARK_PRIMARY,
                  fontWeight: FontWeight.bold,
                ),
                CustomFont(
                  text: 'BSIT-MWA | INF241',
                  fontSize: ScreenUtil().setSp(14),
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ],
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: FB_DARK_PRIMARY,
        unselectedItemColor: FB_TEXT_COLOR_WHITE,
        selectedItemColor: FB_PRIMARY,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: _onTappedBar,
        currentIndex: _selectedIndex,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }
}
