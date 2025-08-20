import 'package:flutter/material.dart';
import 'package:session18/l10n/app_localizations.dart';

var height =
    WidgetsBinding.instance.window.physicalSize.height /
    WidgetsBinding.instance.window.devicePixelRatio;

class ArticleDetails {
  static void showArticleDetails({
    required BuildContext context,
    required String imageUrl,
    required String content,
    required VoidCallback onViewFullArticle,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: EdgeInsets.only(left: 8,top: 8,right: 8,bottom: 20),
          decoration: BoxDecoration(
            color: Theme.of(context).canvasColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    imageUrl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: height * 0.02),
                Text(content, style: Theme.of(context).textTheme.labelSmall),
                SizedBox(height: height * 0.02),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, height*0.07),
                    backgroundColor: Theme.of(context).primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: onViewFullArticle,
                  child: Text(
                    AppLocalizations.of(context)!.viewFullArticle,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
