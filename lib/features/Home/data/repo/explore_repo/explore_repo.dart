import 'package:dio/dio.dart';

import '../../model/top_headlines_response.dart';




class ExploreRepo {
  final Dio dio = Dio();

  Future<NewsResponseModel?> fetchExploreNews({String category = 'general', String? searchQuery}) async {
    try {
      var response = await dio.get(
        'https://newsapi.org/v2/everything',
        queryParameters: {
          'q': searchQuery ?? category,
          'apiKey': '836086f05b344448a16dd41ee51c6320',
          'language': 'en',
        },
      );
      return NewsResponseModel.fromJson(response.data);
    } catch (e) {
      return null;
    }
  }
}