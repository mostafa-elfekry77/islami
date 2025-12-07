import 'package:flutter/material.dart';

class SebhaTab extends StatefulWidget {
  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int counter = 0;
  int phase = 0;

  final List<String> zekrTexts = [
    "سبحان الله",
    "الحمدلله",
    "الله أكبر",
  ];

  void onSebhaPressed() {
    setState(() {
      counter++;

      if (counter == 33) {
        phase++;
        counter = 0;

        if (phase == 3) {
          phase = 0;

          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              backgroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              content: const Text(
                "تم التسبيح 99 مرة و لا تنسى لا إله إلا الله 🌙\nتقبل الله منك",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontFamily: "janna",
                ),
              ),
            ),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SafeArea(
      child: Stack(
        children: [
          /// الخلفية
          Positioned.fill(
            child: Image.asset(
              "assets/images/Background_sebha.png",
              height: double.infinity,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          /// المحتوى
          Column(
            children: [
              SizedBox(height: size.height * 0.10),

              /// اللوجو
              Center(
                child: Image.asset(
                  "assets/images/logo_intro.png",
                  width: size.width * 0.70,
                ),
              ),

              SizedBox(height: size.height * 0.02),

              /// الجملة فوق السبحة
              const Text(
                "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 35,
                  fontFamily: "janna",
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: size.height * 0.04),

              /// السبحة + الكلام اللي جواها
              GestureDetector(
                onTap: onSebhaPressed,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    /// صورة السبحة
                    Image.asset(
                      "assets/images/SebhaBody 1.png",
                      width: size.width * 0.80,
                    ),

                    /// النصوص داخل السبحة
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          zekrTexts[phase],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 33,
                            fontFamily: "janna",
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          "$counter / 33",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontFamily: "janna",
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
