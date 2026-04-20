import 'package:flutter/material.dart';
import 'package:movie_app/core/utils/app_assets.dart';
import 'package:movie_app/core/utils/app_colors.dart';
import 'package:movie_app/features/home/views/pages/home_page.dart';
import 'package:movie_app/features/search/views/pages/search_page.dart';
import 'package:movie_app/features/watch_list/views/pages/watch_list_page.dart';

class BottomNavBarWidget extends StatefulWidget {
  const BottomNavBarWidget({super.key});

  @override
  State<BottomNavBarWidget> createState() => _BottomNavBarWidgetState();
}

class _BottomNavBarWidgetState extends State<BottomNavBarWidget> {
  int currentIndex = 0;
  List<Widget> pages = [
    const HomePage(),
    const SearchPage(),
    const WatchlistPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: AppColors.blue,
              width: 1,
            ),
          ),
        ),
        child: BottomNavigationBar(
          onTap: (value) => setState(() {
            currentIndex = value;
          }),
          currentIndex: currentIndex,
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.primary,
          selectedItemColor: AppColors.blue,
          unselectedItemColor: AppColors.gray,
          selectedLabelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
          items: [
            BottomNavigationBarItem(
              icon: ImageIcon(
                AssetImage(
                  AppAssets.homeIcon,
                ), 
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(
                AssetImage(
                  AppAssets.searchIcon2,
                ), 
              ),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: ImageIcon(
                AssetImage(
                  AppAssets.saveIcon,
                ), 
              ),
              label: 'Watch list',
            ),
          ],
        ),
      ),
      body: pages[currentIndex],
    );
  }
}