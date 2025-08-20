import 'package:session18/app_utils/app_assets.dart';
class CategoryClass{
  String id,title,image;
  CategoryClass({required this.id,required this.title,required this.image});
  static List<CategoryClass>getCategoryList(bool isDark){
    return [
      CategoryClass(
          id: 'general',
          title: 'General',
          image: isDark?AssetsManager.generalLight:AssetsManager.generalDark
      ),
      CategoryClass(
          id: 'business',
          title: 'Business',
          image: isDark?AssetsManager.businessLight:AssetsManager.businessDark
      ),
      CategoryClass(
          id: 'entertainment',
          title: 'Entertainment',
          image: isDark?AssetsManager.entertainmentLight:AssetsManager.entertainmentDark
      ),
      CategoryClass(
          id: 'health',
          title: 'Health',
          image: isDark?AssetsManager.healthLight:AssetsManager.healthDark
      ),
      CategoryClass(
          id: 'science',
          title: 'Science',
          image: isDark?AssetsManager.scienceLight:AssetsManager.scienceDark
      ),
      CategoryClass(
          id: 'technology',
          title: 'Technology',
          image: isDark?AssetsManager.technologyLight:AssetsManager.technologyDark
      ),
      CategoryClass(
          id: 'sports',
          title: 'Sports',
          image: isDark?AssetsManager.sportLight:AssetsManager.sportsDark
      ),
    ];
   }
}