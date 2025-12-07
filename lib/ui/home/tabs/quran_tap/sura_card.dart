
import 'package:flutter/material.dart';
import 'package:islami/core/styles/app_colors.dart';
import 'package:islami/core/styles/text_styles.dart';
import 'package:islami/model/sura_dm.dart';
import 'package:islami/ui/sura_details/sura_details_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SuraCard extends StatelessWidget {
  final SuraDM sura;
  const SuraCard({required this.sura, super.key});

  @override
  Widget build(BuildContext context) {
    return
      InkWell(
        onTap: (){
          storeSuraId(sura.suraNumber);
          Navigator.pushNamed(context,SuraDetailsScreen.routeName,arguments: sura);
        },
        child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Image.asset("assets/images/shap_icon.png",width: 72,),
              Text(sura.suraNumber.toString(),style: TextStyles.smallLabel(textColor: AppColors.white),)
            ],
          ),
          SizedBox(width: 16,),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(sura.nameEn,style: TextStyles.mediumLabel(textColor: AppColors.white),),
                Text(sura.ayatNumber,style: TextStyles.mediumLabel(textColor: AppColors.white),),
        
              ],
            ),
          ),
          SizedBox(width: 16,),
        
          Text(sura.nameAr,style: TextStyles.mediumLabel(textColor: AppColors.white),),
        
        ],
            ),
      );
  }
}

Future<void> storeSuraId(int suraNumber)async{
  SharedPreferences sharedPreferences= await SharedPreferences.getInstance();

}
