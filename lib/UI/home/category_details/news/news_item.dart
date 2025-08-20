import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:session18/UI/home/category_details/news/news_details_widget.dart';
import 'package:session18/app_utils/app_styles.dart';
import 'package:session18/l10n/app_localizations.dart';
import 'package:session18/model/NewsResponse.dart';
import 'package:session18/providers/app_language_provider.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:url_launcher/url_launcher.dart';
class NewsItem extends StatelessWidget {
  News news;
  NewsItem({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return InkWell(
      onTap: (){
       ArticleDetails.showArticleDetails(
           context: context,
           imageUrl: news.urlToImage??'',
           content: news.content??'',
           onViewFullArticle: (){
             openUrl(news.url!);
           }
       );
      },
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
             color: Theme.of(context).canvasColor,
            width: 2
          )
        ),
        child:Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: news.urlToImage??'',
                placeholder: (context, url) => Center(child: CircularProgressIndicator(backgroundColor:  Colors.grey,)),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            SizedBox(height: height*0.02,),
            Text(news.title??'',style: Theme.of(context).textTheme.titleLarge,),
            SizedBox(height: height*0.02,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text('${AppLocalizations.of(context)!.by}:${news.author??''}',style: AppStyles.medium12gray,)),
                Text(formatTimeAgo(news.publishedAt??''),style: AppStyles.medium12gray,)
              ],
            )
          ],
        ) ,
      ),
    );
  }
  String formatTimeAgo(String dateString) {
    final dateTime = DateTime.parse(dateString).toLocal();
    return timeago.format(dateTime);
  }
  Future<void> openUrl(String url) async {
    final Uri uri = Uri.parse(url);  //this parses the url string into protocol,path,host,and query parameter
    if (!await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    )) {
      throw Exception("Could not launch $url");
    }
  }

}
