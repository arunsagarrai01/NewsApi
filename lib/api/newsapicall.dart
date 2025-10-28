import 'dart:convert' as convert;

import 'package:dashboard/Model/news_model.dart';
import 'package:dashboard/core/static.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class newsapicall{

  Future<news?>getnewsapidata() async{
    try{
      var url = Uri.https(staticfile.baseurl,
      staticfile.Path,
      {'q': 'tesla', 'from': "2025-10-24", "apiKey": staticfile.apikey});
      var response = await http.get(url);
      if (response.statusCode.toString().contains("20")) {
        var jsonResponse =
            convert.jsonDecode(response.body);
        var data = news.fromJson(jsonResponse);
        return data;
      } else {
        return null;
      }
    }catch(e){
      if (kDebugMode) {
        print(e.toString());
      }
    }
  }
}