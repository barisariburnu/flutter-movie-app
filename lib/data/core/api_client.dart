import 'dart:convert';
import 'package:flutter_movie_app/data/core/api_constants.dart';
import 'package:http/http.dart';

class ApiClient {
  final Client _client;

  ApiClient(this._client);

  dynamic get(String path) async {
    final Uri uri = new Uri.http('${ApiConstants.BASE_URL}', '/3/$path',
        {"api_key": ApiConstants.API_KEY});

    final response =
        await _client.get(uri, headers: {'Content-Type': 'application/json'});

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception(response.reasonPhrase);
    }
  }
}
