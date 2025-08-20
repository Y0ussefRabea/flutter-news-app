import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:session18/API/api_manager.dart';
import 'package:session18/UI/home/category_details/news/cubit/news_cubit.dart';
import 'package:session18/UI/home/category_details/news/cubit/news_states.dart';
import 'package:session18/app_utils/app_colors.dart';
import 'package:session18/model/NewsResponse.dart';
import 'package:session18/model/category.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../model/SourceResponse.dart';

import 'news_item.dart';

class NewsWidget extends StatefulWidget {
  Sources source;
  CategoryClass ?category;
  NewsWidget({super.key, required this.source,this.category});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  NewsCubit newsCubit =NewsCubit();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    newsCubit.getNewsBySourceId(widget.source.id!);
  }
  @override
  void didUpdateWidget(covariant NewsWidget oldWidget) { //this function updates the state every time you select new source
    super.didUpdateWidget(oldWidget);
    if (oldWidget.source.id != widget.source.id) {
      newsCubit.getNewsBySourceId(widget.source.id!);
    }
  }
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    return BlocProvider(
      create: (context) => newsCubit,
      child: BlocBuilder<NewsCubit,NewsStates>(
          builder: (context, state) {
            if(state is NewsErrorState){
              return Column(
                          children: [
                            Text(
                             state.errorMessage,
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            ElevatedButton(
                              onPressed: () {
                                ApiManager.getNewsBySourceId(widget.category!.id);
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
            else if(state is NewsSuccessState){

                  return ListView.separated(
                      itemBuilder: (context, index) {
                        return NewsItem(news:state.newsList[index] );
                          //Text(newList[index].title??'',style: Theme.of(context).textTheme.headlineSmall,);
                      },
                    separatorBuilder: (context, index) {
                      return SizedBox(height: height*0.02,);
                    },
                    itemCount: state.newsList.length,
                  );
            }else {
              return Center(
                child: CircularProgressIndicator(
                  color: AppColors.grayColor,
                ),
              );

            }

          },
      ),
    );

  }
}
