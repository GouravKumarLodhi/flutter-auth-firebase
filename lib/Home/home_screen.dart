import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nextera_infotech/Bubblebackground/bubble_background.dart';
import 'package:nextera_infotech/Home/tabs/Algo.dart';
import 'package:nextera_infotech/Home/tabs/BlogsTab/Blogs_tab.dart';
import 'package:nextera_infotech/Home/tabs/Service.dart';
import 'package:nextera_infotech/widgets/custom_app_bar.dart';
import 'package:nextera_infotech/widgets/custom_bottom_bar.dart';
import 'package:nextera_infotech/Home/tabs/Home_tab.dart';
import 'package:nextera_infotech/Home/tabs/profile_tab.dart';
import 'package:nextera_infotech/Home/widgets/custom_drawer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  final ValueNotifier<bool> _isBottomBarVisible = ValueNotifier<bool>(true);
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void dispose() {
    _isBottomBarVisible.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: const Color(0xFFFAFAFA),
        extendBody: true,
        extendBodyBehindAppBar: true,
        drawer: const CustomDrawer(),
        appBar: CustomDashboardAppBar(
           onMenuPressed: () {
            _scaffoldKey.currentState?.openDrawer();
          },
        ),
        body: Stack(
          children: [
            const BubbleBackground(),
            NotificationListener<ScrollNotification>(
              onNotification: (ScrollNotification notification) {
                if (notification is ScrollUpdateNotification) {
                  if (notification.scrollDelta! > 15.0 && _isBottomBarVisible.value) {
                    _isBottomBarVisible.value = false;
                  } else if (notification.scrollDelta! < -15.0 && !_isBottomBarVisible.value) {
                    _isBottomBarVisible.value = true;
                  }
                } else if (notification is ScrollEndNotification) {
                  if (!_isBottomBarVisible.value) {
                    _isBottomBarVisible.value = true;
                  }
                }
                return false;
              },
              child: IndexedStack(
                index: _selectedIndex,
                children: [
                  Home(isActive: _selectedIndex == 0),
                  const  BlogsTab(),
                  Algo(isActive: _selectedIndex == 2),
                  const ServicesPage(),
                  const ProfileTab(),
                ],
              ),
            ),
          ],
        ),
        bottomNavigationBar: ValueListenableBuilder<bool>(
          valueListenable: _isBottomBarVisible,
          builder: (context, isVisible, child) {
            return AnimatedSlide(
              duration: const Duration(milliseconds: 300),
              offset: isVisible ? Offset.zero : const Offset(0, 1.5),
              curve: Curves.easeInOutCubic,
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 250),
                opacity: isVisible ? 1.0 : 0.0,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 15),
                  child: CustomBottomNavBar(
                    selectedIndex: _selectedIndex,
                    onItemSelected: (index) {
                      if (_selectedIndex != index) {
                        setState(() {
                          _selectedIndex = index;
                        });
                      }
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
