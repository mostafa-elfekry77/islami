import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/styles/app_colors.dart';
import 'package:islami/model/sura_dm.dart';
import 'package:islami/ui/home/tabs/hades_tab.dart';
import 'package:islami/ui/home/tabs/quran_tap/quran_tab.dart';
import 'package:islami/ui/home/tabs/radio_tab.dart';
import 'package:islami/ui/home/tabs/sebha_tab.dart';
import 'package:islami/ui/home/tabs/time_tab.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = "/homeScreen";

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0; // الهوم يظهر أولاً

  // صفحات التابات
  final List<Widget> tabs = [
    QuranTab(),    // الهوم
    HadesTab(),
    TimeTab(),     // تظهر لما المستخدم يضغط على الأيقونة
    RadioTab(),
    SebhaTab(),
  ];

  @override
  void initState() {
    super.initState();
    SuraDM.generateSuraaList();
  }

  void _changeItem(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.black,
      body: tabs[_currentIndex], // عرض التاب الحالي
      bottomNavigationBar: CurvedNavigationBar(
        index: _currentIndex,
        backgroundColor: AppColors.black,
        color: AppColors.gold,
        buttonBackgroundColor: AppColors.white,
        items: [
          Image.asset(
            "assets/images/quran_icon.png",
            width: 30,
            height: 30,
            color: AppColors.black,
          ),
          Image.asset(
            "assets/images/hades_icon.png",
            width: 30,
            height: 30,
            color: AppColors.black,
          ),
          Icon(Icons.timelapse_outlined, color: AppColors.black, size: 30), // TimeTab
          Icon(Icons.radio, color: AppColors.black, size: 30),
          Image.asset(
            "assets/images/sebha_icon.png",
            width: 30,
            height: 30,
            color: AppColors.black,
          ),
        ],
        onTap: _changeItem,
      ),
    );
  }
}
