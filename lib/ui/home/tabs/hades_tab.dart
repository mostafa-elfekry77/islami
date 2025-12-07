import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/core/styles/app_colors.dart';
import 'package:islami/model/hadeth_dm.dart';

class HadesTab extends StatefulWidget {
  const HadesTab({super.key});

  @override
  State<HadesTab> createState() => _HadesTabState();
}

class _HadesTabState extends State<HadesTab> {
  List<HadethDm> ahadeth=[];
  @override
  void initState() {
    super.initState();
    loadAhadeth();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            "assets/images/hadith_bg.png",
            fit: BoxFit.cover,
          ),
        ),

        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  AppColors.black.withOpacity(1.0),
                  AppColors.black.withOpacity(0.9),
                  AppColors.black.withOpacity(0.8),
                  AppColors.black.withOpacity(0.2),

                ],
              ),
            ),
          ),
        ),
      ],
    );

  }
}

Future<void> loadAhadeth()async {
  var content=await rootBundle.loadString("assets/Hadeethkarem/Hadeeth");

}
