import 'package:flutter/material.dart';
import 'package:session18/API/api_manager.dart';
import 'package:session18/UI/home/category_details/category_details.dart';
import 'package:session18/UI/home/category_details/news/news_details_widget.dart';
import 'package:session18/app_utils/app_assets.dart';
import 'package:session18/app_utils/app_colors.dart';
import 'package:session18/app_utils/app_routes.dart';
import 'package:session18/app_utils/app_styles.dart';
import 'package:session18/l10n/app_localizations.dart';
import 'package:session18/model/category.dart';

import 'category_details/news/news_item.dart';

class SearchScreen extends StatefulWidget {

   SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchController=TextEditingController();
  CategoryClass ?category;
  String query='';
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed:(){
                    Navigator.pushNamed(context, AppRoutes.homeRouteName);
                  } ,
                    icon: Icon(Icons.arrow_back_ios_new_outlined),color: Theme.of(context).canvasColor,),
                  Expanded(
                    child: TextField(
                      controller: searchController,
                      cursorColor:Theme.of(context).canvasColor ,
                      decoration: InputDecoration(
                        prefixIcon: ImageIcon(AssetImage(AssetsManager.searchIcon),color: Theme.of(context).canvasColor,),
                        suffixIcon:IconButton(onPressed: (){
                          searchController.clear();
                          setState(() {
                            query='';
                          });
                        }, icon:Icon( Icons.close,color: Theme.of(context).canvasColor)),
                        border: outlinedInputBorder(context),
                        focusedBorder: outlinedInputBorder(context),
                        hintText: AppLocalizations.of(context)!.search,
                        hintStyle: Theme.of(context).textTheme.headlineMedium,
                      ),
                      onSubmitted: (value) {
                        query=value;
                        setState(() {
                        });
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: height*0.02,),
              Expanded(
                  child: FutureBuilder(
                      future: ApiManager.searchForNews(query),
                      builder:(context, snapshot) {
                        //todo:loading
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator(color: Colors.grey));
                        }
                        //todo:error=>client
                        else if (snapshot.hasError) {
                          return Column(
                            children: [
                              Text(
                                AppLocalizations.of(context)!.somethingWentWrong,
                                style: Theme.of(context).textTheme.labelMedium,
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  ApiManager.searchForNews(query);
                                  setState(() {});
                                },
                                child: Text(
                                  AppLocalizations.of(context)!.tryAgain,
                                  style: Theme.of(context).textTheme.labelMedium,
                                ),
                              ),
                            ],
                          );
                        }
                        //todo server=>success
                        var newsList=snapshot.data?.articles??[];
                        // if (newsList.isEmpty) {
                        //   return Center(child: Column(
                        //     mainAxisAlignment: MainAxisAlignment.center,
                        //     children: [
                        //       Icon(Icons.error,color: Theme.of(context).canvasColor,size: 50,),
                        //       SizedBox(height: height*0.02,),
                        //       Text(AppLocalizations.of(context)!.resultsNotFound,style: Theme.of(context).textTheme.headlineMedium,),
                        //     ],
                        //   ));
                        // }
                        return ListView.separated(
                          itemBuilder: (context, index) {
                            return NewsItem(news:newsList[index] );
                          },
                          separatorBuilder: (context, index) {
                            return SizedBox(height: height*0.02,);
                          },
                          itemCount: newsList.length,
                        );

                      },
                  )
              )
            ],
          ),
        ),
      ),
    );

  }

  OutlineInputBorder outlinedInputBorder(BuildContext context) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: Theme.of(context).canvasColor),
    );
  }
}
