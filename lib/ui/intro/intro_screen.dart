import 'package:flutter/material.dart';
import 'package:islami/core/styles/app_colors.dart';
import 'package:islami/ui/home/home_screen.dart';

class IntroScreen extends StatefulWidget {
  static String get routeName => "intro_screen";
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  PageController _pageController = PageController(); // للتحكم في PageView
  int currentPage = 0; // لتحديد الصفحة الحالية

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var onPageChanged;
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          // PageView يحتوي على كل الصفحات
          PageView(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() {
                currentPage = index; // تحديث الصفحة الحالية
              });
            },
            children: [
              // الصفحة الأولى
              Column(
                children: [
                  SizedBox(height: 30),
                  Image.asset("assets/images/logo_intro.png", width: 250, height: 200),
                  Center(child: Image.asset("assets/images/trhb bkm.png", width: 350, height: 400)),
                  SizedBox(height: 10),
                  Text(
                    "Welcome To Islmi App",
                    style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 28,
                      fontFamily: "janna",
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              // الصفحة الثانية
              Column(
                children: [
                  SizedBox(height: 30),
                  Image.asset("assets/images/logo_intro.png", width: 250, height: 200),
                  Center(child: Image.asset("assets/images/f2.png", width: 400, height: 400)),
                  SizedBox(height: 10),
                  Text(
                    "Welcome To Islami",
                    style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 28,
                      fontFamily: "janna",
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "\nWe Are Very Excited To Have \n     You In Our Community",
                    style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 20,
                      fontFamily: "janna",
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),

              // الصفحة الثالثة
              Column(
                children: [
                  SizedBox(height: 30),
                  Image.asset("assets/images/logo_intro.png", width: 250, height: 200),
                  Center(child: Image.asset("assets/images/f3.png", width: 400, height: 400)),
                  SizedBox(height: 10),
                  Text(
                    "Reading the Quran",
                    style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 28,
                      fontFamily: "janna",
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "\nRead, and your Lord is the Most Generous",
                    style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 20,
                      fontFamily: "janna",
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),

              // الصفحة الرابعة
              Column(
                children: [
                  SizedBox(height: 40),
                  Image.asset("assets/images/logo_intro.png", width: 250, height: 200),
                  Center(child: Image.asset("assets/images/f4.png", width: 400, height: 400)),
                  SizedBox(height: 20),
                  Text(
                    "Bearish",
                    style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 28,
                      fontFamily: "janna",
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "\nPraise the name of your Lord,the Most High",
                    style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 20,
                      fontFamily: "janna",
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ],
          ),

          // الزرار ثابت أسفل يمين الصفحة
          Positioned(
            bottom: 50, // التحكم في ارتفاع الزرار من تحت
            right: 40, // التحكم في المسافة من اليمين
            child: ElevatedButton(
              style:ElevatedButton.styleFrom(
                backgroundColor: AppColors.gold,
                foregroundColor: AppColors.black,
              ),
              onPressed: () {
                if (currentPage < 3) {
                  // لو مش آخر صفحة → نروح للصفحة التالية
                  _pageController.animateToPage(
                    currentPage + 1,
                    duration: Duration(milliseconds: 700),
                    curve: Curves.easeIn,
                  );
                } else {
                  // آخر صفحة → ممكن تعمل Navigation للصفحة الرئيسية
                  // مثال: Navigator.pushReplacementNamed(context, HomeScreen.routeName);
                  Navigator.pushReplacementNamed(context, HomeScreen.routeName);
                  // للعرض التجريبي
                }
              },
              child: Text(currentPage < 3 ? "Next" : "OK"), // النص يغير حسب الصفحة
            ),
          ),
        ],
      ),
    );
  }
}
