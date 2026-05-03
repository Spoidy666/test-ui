import 'package:flutter/material.dart';
import 'package:test_ui/pages/nav_bar_pages/dashboard.dart';
import 'package:test_ui/pages/nav_bar_pages/api_page.dart';
import 'package:test_ui/pages/nav_bar_pages/profile_editor.dart';
import 'package:test_ui/pages/profile_page.dart';
import 'package:test_ui/settings/settings_page.dart';
import 'package:test_ui/widgets/Custom/custom_appbar.dart';
import 'package:test_ui/widgets/Custom/custom_bottom_navbar.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;

  final pages = [DashboardPage(), ApiPage(), ProfilePage(), ProfileEditor()];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: CustomAppBar(
          username: "",
          onSettingsTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (ctx) {
                  return SettingsPage();
                },
              ),
            );
          },
        ),
        body: pages[currentIndex],
        extendBody: true,

        bottomNavigationBar: CustomBottomNavBar(
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
        ),
      ),
    );
  }
}
