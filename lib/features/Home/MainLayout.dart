import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:newsapp/features/Home/views/exploreView.dart';
import 'package:newsapp/features/Weather/views/weatherView.dart';

import '../Bookmark/views/bookmarkView.dart';
import 'views/homeView.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeView(),
    const ExploreView(),
    const BookmarkView(),
    const WeatherView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _currentIndex == 0
          ? PreferredSize(
        preferredSize: Size.fromHeight(80.h),
        child: AppBar(
          backgroundColor: const Color(0xffEEF1F9),
          elevation: 0,
          title: Padding(
            padding: EdgeInsets.only(top: 10.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Good Morning,', style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
                    Text('Ahmed Saber', style: TextStyle(color: Colors.black87, fontSize: 16.sp, fontWeight: FontWeight.bold)),
                    Text('Sun 9 April, 2023', style: TextStyle(color: Colors.black, fontSize: 18.sp, fontWeight: FontWeight.bold)),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.wb_sunny, color: Colors.orange),
                    SizedBox(width: 5.w),
                    Text('Sunny 32°C', style: TextStyle(color: Colors.black54, fontSize: 14.sp)),
                  ],
                )
              ],
            ),
          ),
        ),
      )
          : null,

      body: _pages[_currentIndex],

      // الـ Bottom Navigation Bar
      bottomNavigationBar: Container(
        margin: EdgeInsets.all(20.h),
        padding: EdgeInsets.symmetric(vertical: 10.h),
        decoration: BoxDecoration(
          color: const Color(0xffFDEEF1),
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(Icons.home_filled, "Home", 0),
            _buildNavItem(Icons.public, "Explore", 1),
            _buildNavItem(Icons.bookmark_border, "Bookmark", 2),
            _buildNavItem(Icons.wb_cloudy_outlined, "Weather", 3),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    bool isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _currentIndex = index),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xff231F20) : Colors.transparent,
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? Colors.white : Colors.black54),
            if (isSelected) ...[
              SizedBox(width: 8.w),
              Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ]
          ],
        ),
      ),
    );
  }
}