

import 'movies.dart';
import '../meta.dart';

class MoviesResponse {
  String? status;
  String? statusMessage;
  Movies? data;
  Meta? meta;

  MoviesResponse({this.status, this.statusMessage, this.data, this.meta});

  factory MoviesResponse.fromJson(Map<String, dynamic> data) {
    return MoviesResponse(
      status: data['status'] as String?,
      statusMessage: data['status_message'] as String?,
      data: data['data'] == null
          ? null
          : Movies.fromMap(data['data'] as Map<String, dynamic>),
      meta: data['@meta'] == null
          ? null
          : Meta.fromJson(data['@meta'] as Map<String, dynamic>),
    );
  }
}
