import 'dart:convert';

class Meta {
  int? apiVersion;
  String? executionTime;

  Meta({this.apiVersion, this.executionTime});

  factory Meta.fromJson(Map<String, dynamic> data) => Meta(
    apiVersion: data['api_version'] as int?,
    executionTime: data['execution_time'] as String?,
  );
}
