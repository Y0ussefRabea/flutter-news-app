import 'package:flutter/material.dart';
import 'package:session18/app_utils/app_assets.dart';
import 'package:session18/app_utils/app_colors.dart';
import 'package:session18/l10n/app_localizations.dart';
import 'package:session18/model/category.dart';

class CategoryItem extends StatelessWidget {
  CategoryClass category;
  int index;
   CategoryItem({super.key,required this.category,required this.index});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Stack(
      alignment: (index%2==0)?Alignment.bottomRight:Alignment.bottomLeft,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(category.image),
          ),
        Container(
          margin:EdgeInsets.all(16) ,
          padding:(index%2==0)? EdgeInsets.only(left: 16):EdgeInsets.only(right: 16),
          width:width*0.46,
           // height: height*0.07,
            decoration: BoxDecoration(
              color: AppColors.btnBgColor,
              borderRadius: BorderRadius.circular(84)
            ),
            child: Row(
              textDirection:(index%2==0)?TextDirection.ltr:TextDirection.rtl ,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppLocalizations.of(context)!.viewAll,
                  style:Theme.of(context).textTheme.bodyLarge ,
                ),
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Theme.of(context).primaryColor,
                  child: ImageIcon(AssetImage((index%2==0)?AssetsManager.arrowForward:AssetsManager.arrowBackward),color: Theme.of(context).canvasColor,),
                )
              ],
            )
        )
      ],
    );
  }
}
