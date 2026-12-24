import 'package:dio/dio.dart';
import 'package:news/api/api_constants.dart';
import 'package:news/api/api_end_points.dart';
import 'package:news/api/dio/dio_interceptor.dart';
import 'package:news/models/news/news_response.dart';
import 'package:news/models/source/Source_response.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioManager {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://newsapi.org',
      queryParameters: {'apiKey': ApiConstants.apiKey},
      sendTimeout: Duration(seconds: 2),
      receiveTimeout: Duration(seconds: 3),
    ),
  );
  // TODO: PrettyDioLogger
  /*..interceptors.add(
            PrettyDioLogger(
              requestHeader: true,
              requestBody: true,
              responseBody: true,
              responseHeader: true,
              error: true,
            ),
          );*/
  // TODO: LogInterceptor
  /* ..interceptors.add(LogInterceptor(responseBody: true));*/

  DioManager() {
    dio.interceptors.add(DioInterceptor());
    PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: true,
      error: true,
    );
  }

  /*
https://newsapi.org/v2/top-headlines/sources?apiKey=83892a706af24518b3ebaf0ed0cbc0af
*/
  Future<SourceResponse> getSources({
    required String categoryId,
    required String language,
  }) async {
    try {
      var response = await dio.get(
        ApiEndPoints.sourceApi,
        queryParameters: {'category': categoryId, 'language': language},
      );

      /// json
      var json = response.data;

      /// json => object
      return SourceResponse.fromJson(json);

      // /// summary
      // return SourceResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /*
  https://newsapi.org/v2/everything?q=bitcoin&apiKey=83892a706af24518b3ebaf0ed0cbc0af
   */
  Future<NewsResponse> getNewsBySourceId({
    required String sourceId,
    required String language,
    String? query,
    int page = 1,
    int pageSize = 20,
  }) async {
    try {
      var response = await dio.get(
        ApiEndPoints.newsApi,
        queryParameters: {
          'sources': sourceId,
          'language': language,
          if (query != null && query.trim().isNotEmpty) ...{
            'q': query.trim().toLowerCase(),
          },
          'page': page.toString(),
          'pageSize': pageSize.toString(),
        },
      );
      // NewsResponse.fromJson(response.data);
      if (response.statusCode == 200) {
        return NewsResponse.fromJson(response.data);
      } else {
        throw Exception('Failed to get News: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
