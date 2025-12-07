import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/styles/app_colors.dart';
import 'package:islami/ui/home/home_screen.dart';
import 'package:islami/ui/intro/Intro_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName ="/splashScreen";
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 5),(){
      Navigator.pushReplacementNamed(context, IntroScreen.routeName);
    });
  }
  @override
  Widget build(BuildContext context) {
    var size =MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.black,
      body:Stack(
        alignment: Alignment.center,
        children: [
          Center(
            child: Image.asset("assets/images/islami_logo.png",width: size.width *0.4,).zoomIn(delay:Duration(seconds: 2)).slideUp(delay:Duration(seconds: 2)),
          ),
           Positioned(
             bottom: 20,
               left: 0,
               right: 0,
               child:Image.asset
           ("assets/images/routegold.png",width: size.width *0.6,).zoomIn(delay:Duration(seconds: 1)).slideUp(delay:Duration(seconds: 1))
           ),
        ],
      ) ,
    );
  }
}
