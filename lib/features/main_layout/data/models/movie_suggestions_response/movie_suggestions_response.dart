import 'package:movie/features/main_layout/data/models/meta.dart';

import 'movie_suggestions.dart';

class MovieSuggestionsResponse {
  String? status;
  String? statusMessage;
  MovieSuggestions? data;
  Meta? meta;

  MovieSuggestionsResponse({
    this.status,
    this.statusMessage,
    this.data,
    this.meta,
  });

  factory MovieSuggestionsResponse.fromJson(Map<String, dynamic> data) {
    return MovieSuggestionsResponse(
      status: data['status'] as String?,
      statusMessage: data['status_message'] as String?,
      data: data['data'] == null
          ? null
          : MovieSuggestions.fromJson(data['data'] as Map<String, dynamic>),
      meta: data['@meta'] == null
          ? null
          : Meta.fromJson(data['@meta'] as Map<String, dynamic>),
    );
  }
}
