import 'package:movie/features/main_layout/data/models/meta.dart';

import 'movie_details.dart';

class MovieDetailsResponse {
  String? status;
  String? statusMessage;
  MovieDetails? data;
  Meta? meta;

  MovieDetailsResponse({this.status, this.statusMessage, this.data, this.meta});

  factory MovieDetailsResponse.fromJson(
    Map<String, dynamic> data,
  ) {
    return MovieDetailsResponse(
      status: data['status'] as String?,
      statusMessage: data['status_message'] as String?,
      data: data['data'] == null
          ? null
          : MovieDetails.fromJson(data['data'] as Map<String, dynamic>),
      meta: data['@meta'] == null
          ? null
          : Meta.fromJson(data['@meta'] as Map<String, dynamic>),
    );
  }
}
