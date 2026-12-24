import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news/api/api_constants.dart';
import 'package:news/api/api_end_points.dart';
import 'package:news/models/news/news_response.dart';
import 'package:news/models/source/Source_response.dart';

class ApiManager {
  /*
https://newsapi.org/v2/top-headlines/sources?apiKey=83892a706af24518b3ebaf0ed0cbc0af
*/
  static Future<SourceResponse> getSources({
    required String categoryId,
    required String language,
  }) async {
    try {
      Uri url = Uri.https(ApiConstants.baseUrl, ApiEndPoints.sourceApi, {
        'apiKey': ApiConstants.apiKey,
        'category': categoryId,
        'language': language,
      });
      var response = await http.get(url);
      var responseBody = response.body;

      /// String
      /// String => json
      var json = jsonDecode(responseBody);

      /// json => object
      return SourceResponse.fromJson(json);
      // /// summary
      // SourceResponse.fromJson(jsonDecode(response.body));
    } catch (e) {
      rethrow;
    }
  }

  /*
  https://newsapi.org/v2/everything?q=bitcoin&apiKey=83892a706af24518b3ebaf0ed0cbc0af
   */

  static Future<NewsResponse> getNewsBySourceId({
    required String sourceId,
    required String language,
    String? query,
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      Uri url = Uri.https(ApiConstants.baseUrl, ApiEndPoints.newsApi, {
        'sources': sourceId,
        'language': language,
        if (query != null && query.trim().isNotEmpty) ...{
          'q': query.trim().toLowerCase(),
        },
        'apiKey': ApiConstants.apiKey,
        'page': page.toString(),
        'pageSize': pageSize.toString(),
      });

      var response = await http.get(url);

      if (response.statusCode == 200) {
        var json = jsonDecode(response.body);
        return NewsResponse.fromJson(json);
      } else {
        throw Exception('Failed to get News: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
// TODO: throw, rethrow
