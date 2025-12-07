import 'package:flutter/material.dart';
import 'package:islami/core/styles/app_colors.dart';
import 'package:islami/core/styles/text_styles.dart';
import 'package:islami/model/sura_dm.dart';
import 'package:islami/ui/home/tabs/quran_tap/sura_card.dart';

class QuranTab extends StatefulWidget {
  const QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<SuraDM> searchList = [];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/quran_Background.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.center,
                child: Image.asset(
                  "assets/images/logo_intro.png",
                  width: MediaQuery.of(context).size.width * 0.6,
                ),
              ),

              SizedBox(height: 16),

              // -------------------- Search Field --------------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: TextFormField(
                  onChanged: (input) {
                    _searshInSurasList(input);
                  },

                  style: TextStyle(color: Colors.white), // ← لون الكتابة أبيض
                  cursorColor: Colors.white,

                  decoration: InputDecoration(
                    hintText: "ابحث عن السوره",
                    hintStyle: TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: AppColors.black.withAlpha(95),

                    prefixIcon: ImageIcon(
                      AssetImage("assets/images/quran_icon.png"),
                      color: AppColors.gold,
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(width: 1, color: AppColors.gold),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(width: 1, color: AppColors.gold),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 16),

              // -------------------- Suras List --------------------
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    List<SuraDM> listToShow =
                    searchList.isEmpty ? SuraDM.surasList : searchList;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        if (searchList.isEmpty)
                          Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Text(
                              "القرآن الكريم",
                              style: TextStyles.mediumLabel(
                                  textColor: AppColors.white),
                            ),
                          ),

                        SizedBox(height: 16),

                        Expanded(
                          child: ListView.separated(
                            padding: EdgeInsets.all(16),
                            itemBuilder: (context, index) =>
                                SuraCard(sura: listToShow[index]),

                            separatorBuilder: (_, __) => Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Divider(
                                indent: 40,
                                endIndent: 40,
                                color: AppColors.white,
                              ),
                            ),

                            itemCount: listToShow.length,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // -------------------- Search Function --------------------
  void _searshInSurasList(String input) {
    if (input.isEmpty) {
      searchList = [];
    } else {
      searchList = SuraDM.surasList
          .where((e) => e.nameAr.contains(input))
          .toList();

      if (searchList.isEmpty) {
        searchList = SuraDM.surasList
            .where((e) => e.nameEn.toLowerCase().contains(input.toLowerCase()))
            .toList();
      }
    }

    setState(() {});
  }
}
