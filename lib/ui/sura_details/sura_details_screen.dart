import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/core/styles/app_colors.dart';
import 'package:islami/core/styles/text_styles.dart';
import 'package:islami/model/sura_dm.dart';

class SuraDetailsScreen extends StatefulWidget {
  static const String routeName = "/suraDetails";

  const SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  late SuraDM sura;
  String? content;

  @override
  Widget build(BuildContext context) {
    sura = ModalRoute.of(context)!.settings.arguments as SuraDM;

    if (content == null) {
      readSuraDetails(sura.suraNumber);
    }

    return Scaffold(
      backgroundColor: AppColors.black,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.gold,
        title: Text(
          sura.nameEn,
          style: TextStyles.mediumLabel(),
        ),
        centerTitle: true,
      ),

      body: content == null
          ? Center(child: CircularProgressIndicator())
          : Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [

                  Image.asset("assets/images/img_right_corner.png"),
                  Expanded(
                    child: Text(
                      sura.nameAr,
                      style: TextStyles.mediumLabel(),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Image.asset("assets/images/img_left_corner.png"),
                ],
              ),
            ),

            // نص السورة
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Text(
                  content ?? "",
                  style: TextStyles.largeBody(),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            // ديكور تحت
            Image.asset("assets/images/img_bottom_decoration.png"),
          ],
        ),
      ),
    );
  }

  Future<void> readSuraDetails(int suraNumber) async {
    String suraContent = await rootBundle.loadString(
      "assets/Suras/$suraNumber.txt",
    );

    List<String> suraAyas = suraContent.trim().split("\n");

    suraContent = "";
    for (int i = 0; i < suraAyas.length; i++) {
      suraContent += "[${i + 1}] ${suraAyas[i].trim()} ";
    }

    setState(() {
      content = suraContent;
    });
  }
}
