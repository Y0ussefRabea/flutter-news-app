import 'package:flutter/material.dart';
import 'package:session18/UI/home/category_fragment/widget/category_item.dart';
import 'package:session18/l10n/app_localizations.dart';
import 'package:session18/model/category.dart';
import 'package:session18/providers/app_theme_provider.dart';
import 'package:provider/provider.dart';
typedef OnCategoryItemClick=void Function(CategoryClass);
class CategoryFragment extends StatelessWidget {
  OnCategoryItemClick onCategoryItemClick;
  List<CategoryClass> categoryList = [];
  CategoryFragment({super.key,required this.onCategoryItemClick});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    categoryList = CategoryClass.getCategoryList(
      themeProvider.appTheme == ThemeMode.dark ? true : false,
    );
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.of(context)!.goodMorningMessage,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        SizedBox(height: height * 0.02),
        Expanded(
          child: ListView.separated(
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  //todo:show category details
                  onCategoryItemClick(categoryList[index]);
                },
                child: CategoryItem(
                  category: categoryList[index],
                  index: index,
                ),
              );
            },
            separatorBuilder: (context, index) {
              return SizedBox(height: height * 0.02);
            },
            itemCount: 7,
          ),
        ),
      ],
    );
  }
}
