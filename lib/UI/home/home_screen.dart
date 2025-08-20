import 'package:flutter/material.dart';
import 'package:session18/UI/home/category_details/category_details.dart';
import 'package:session18/UI/home/category_fragment/category_fragment.dart';
import 'package:session18/app_utils/app_assets.dart';
import 'package:session18/app_utils/app_colors.dart';
import 'package:session18/app_utils/app_routes.dart';
import 'package:session18/app_utils/app_styles.dart';
import 'package:session18/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'package:session18/model/NewsResponse.dart';
import 'package:session18/model/category.dart';
import 'package:session18/providers/app_language_provider.dart';
import 'package:session18/providers/app_theme_provider.dart';


class HomeScreen extends StatefulWidget {
  HomeScreen({super.key,});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late News news;
  String? selectedTheme;
  String? selectedLanguage;
  @override
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var languageProvider = Provider.of<AppLanguageProvider>(context);
    var themeProvider = Provider.of<AppThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
         selectedCategory==null?
          AppLocalizations.of(context)!.home:selectedCategory!.title,//todo:show the specific title of every screen
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        centerTitle: true,
        actions: [
          InkWell(
            onTap: (){
             Navigator.pushNamed(context, AppRoutes.searchRouteName);
            },
              child: ImageIcon(AssetImage(AssetsManager.searchIcon)
          )

          )
        ],
      ),
      drawer: Drawer(
        child: Container(
          color: AppColors.blackColor,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: AppColors.whiteColor),
                child: Text(
                  AppLocalizations.of(context)!.new_app,
                  style: Theme.of(context).textTheme.headlineLarge,
                  textAlign: TextAlign.center,
                ),
              ),
              InkWell(
                onTap: () {
                  onHomeClick();
                },
                child: ListTile(
                  leading: Image.asset(AssetsManager.homeIcon),
                  title: Text(
                    AppLocalizations.of(context)!.go_to_home,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                ),
              ),
              Divider(
                color: AppColors.whiteColor,
                indent: width * 0.05,
                endIndent: width * 0.05,
              ),
              SizedBox(height: height * 0.01),
              Column(
                children: [
                  ListTile(
                    leading: Image.asset(AssetsManager.themeIcon),
                    title: Text(
                      AppLocalizations.of(context)!.theme,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.05),
                    padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    //theme drop down menu
                    child: DropdownButton(
                      underline: SizedBox(),
                      iconDisabledColor: AppColors.whiteColor,
                      iconEnabledColor: AppColors.whiteColor,
                      iconSize: 30,
                      isExpanded: true,
                      value: themeProvider.appTheme == ThemeMode.dark
                          ? AppLocalizations.of(context)!.dark
                          : AppLocalizations.of(context)!.light,
                      dropdownColor: AppColors.blackColor,
                      style: AppStyles.medium20White,
                      onChanged: (newValue) {
                        selectedTheme = newValue;
                        setState(() {});
                        if (newValue == AppLocalizations.of(context)!.light) {
                          themeProvider.changeTheme(ThemeMode.light);
                        } else {
                          themeProvider.changeTheme(ThemeMode.dark);
                        }
                      },
                      items:
                          [
                                (AppLocalizations.of(context)!.light),
                                (AppLocalizations.of(context)!.dark),
                              ]
                              .map(
                                (theme) => DropdownMenuItem(
                                  value: theme,
                                  child: Text(theme),
                                ),
                              )
                              .toList(),
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  Divider(
                    color: AppColors.whiteColor,
                    indent: width * 0.05,
                    endIndent: width * 0.05,
                  ),
                  ListTile(
                    leading: Image.asset(AssetsManager.languageIcon),
                    title: Text(
                      AppLocalizations.of(context)!.language,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: width * 0.05),
                    padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: DropdownButton<String>(
                      iconDisabledColor: AppColors.whiteColor,
                      iconEnabledColor: AppColors.whiteColor,
                      iconSize: 30,
                      isExpanded: true,
                      value: languageProvider.appLanguage == 'en'
                          ? AppLocalizations.of(context)!.english
                          : AppLocalizations.of(context)!.arabic,
                      dropdownColor: AppColors.blackColor,
                      style: AppStyles.medium20White,
                      underline: SizedBox(),
                      items:
                          [
                                AppLocalizations.of(context)!.english,
                                AppLocalizations.of(context)!.arabic,
                              ]
                              .map(
                                (language) => DropdownMenuItem(
                                  value: language,
                                  child: Text(language),
                                ),
                              )
                              .toList(),
                      onChanged: (newValue) {
                        selectedLanguage = newValue;
                        setState(() {});
                        if (newValue == AppLocalizations.of(context)!.arabic) {
                          languageProvider.changeLanguage('ar');
                        } else {
                          languageProvider.changeLanguage('en');
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: selectedCategory == null
            ? CategoryFragment(onCategoryItemClick: onCategoryItemClick)
            : CategoryDetails(category: selectedCategory!,),
      ),
    );
  }

  CategoryClass? selectedCategory;
  void onCategoryItemClick(CategoryClass newSelectedCategory) {
    selectedCategory = newSelectedCategory;
    setState(() {
    });
  }
  void onHomeClick(){
    selectedCategory=null;//todo:when the selected category equal null , this means that we are in the home screen
    Navigator.pop(context); //todo:this makes the drawer disappear after returning to the home screen
    setState(() {

    });
  }

}
