// ignore_for_file: unnecessary_overrides

import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:warung_madura_gmedia/common/services/local/local_storage.dart';
import 'package:warung_madura_gmedia/common/services/network/url.dart';

class TokenInterceptor extends QueuedInterceptor {
  final _storage = LocalStorage.instance;

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    RequestOptions customOptions = options;

    if (!Url.excludedPath.contains(options.path)) {
      customOptions.headers = {
        HttpHeaders.acceptHeader: ContentType.json,
        HttpHeaders.authorizationHeader: 'Bearer ${await _storage.token}'
      };

      log(await _storage.token);
    } else {
      customOptions.headers = {
        HttpHeaders.acceptHeader: ContentType.json,
      };
    }

    log(
      customOptions.headers.toString(),
      name: "Headers from TokenInterceptor",
    );

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    super.onError(err, handler);
  }
}
