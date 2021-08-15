import 'package:flutter_movie_app/data/models/movie_model.dart';

class MoviesResultModel {
  MoviesResultModel({required this.movies});

  List<MovieModel> movies = new List.empty(growable: true);

  MoviesResultModel.fromJson(Map<String, dynamic> json) {
    if (json['results'] != null) {
      json['results'].forEach((v) {
        movies.add(MovieModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.movies.isNotEmpty) {
      data['results'] = this.movies.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
