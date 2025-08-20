import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:session18/API/api_constants.dart';
import 'package:session18/API/end_points.dart';
import 'package:session18/model/NewsResponse.dart';
import 'package:session18/model/SourceResponse.dart';


class ApiManager {
  static Future<SourceResponse> getSources(String categoryId) async {
    Uri url = Uri.https(ApiConstants.baseUrl, EndPoints.sourceApi, {
      'apiKey': ApiConstants.apiKey,
      'category':categoryId
    });
    try{
      var response = await http.get(url);
      var responseBody = response.body; //string
      //todo:convert from String to json
      var json=jsonDecode(responseBody);
      //todo:convert from json to object
      return SourceResponse.fromJson(json);
    }
    catch(e){
      throw e;
    }

  }
  static Future<NewsResponse>  getNewsBySourceId(String sourceId) async {
    Uri url=Uri.http(
        ApiConstants.baseUrl,
      EndPoints.newsApi,
      {
        "apiKey":ApiConstants.apiKey,
       "sources":sourceId
      }
    );
    try{
      var response=await http.get(url);
      var responseBody=response.body; //todo:string
      var json=jsonDecode(responseBody);//todo:json
      return NewsResponse.fromJson(json);
    }catch(e){
      throw e;
    }

  }
  static Future<NewsResponse>  searchForNews(String query) async {
    Uri url=Uri.http(
        ApiConstants.baseUrl,
      EndPoints.newsApi,
      {
        "apiKey":ApiConstants.apiKey,
        "q":query
      }
    );
    try{
      var response=await http.get(url);
      var responseBody=response.body; //todo:string
      var json=jsonDecode(responseBody);//todo:json
      return NewsResponse.fromJson(json);
    }catch(e){
      throw e;
    }

  }
}
