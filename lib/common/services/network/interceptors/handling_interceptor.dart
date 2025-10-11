// ignore_for_file: unnecessary_overrides
import 'package:dio/dio.dart';
import 'package:get/get.dart' as state;
import 'package:warung_madura_gmedia/common/services/local/local_storage.dart';
import 'package:warung_madura_gmedia/common/utils/constants/api_constant.dart';
import 'package:warung_madura_gmedia/common/widgets/toast_custom.dart';
import 'package:warung_madura_gmedia/screen/auth/presentation/screen/login_screen.dart';

///Interceptor for debugging
class HandlingInterceptor extends QueuedInterceptor {
  final _storage = LocalStorage.instance;

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == null) {
      CustomToast.error(
          message:
              "Sorry, unable to connect to server. Please check your internet connection.");
    } else {
      if (err.response?.statusCode == 401) {
        final token = await _storage.token;

        if (token.isEmpty) {
          CustomToast.error(
              message: err.response?.data[ApiConstant.error] ??
                  "An error occurred. Please try again later.Code : ${err.response?.statusCode}.");
        } else {
          CustomToast.error(
              message: "The session is over. Please log in again");

          await _storage.deleteData().then((_) {
            state.Get.offAll(() => const LoginScreen());
          });
        }
      } else {
        if (err.response!.data.toString().contains('<!DOCTYPE html>')) {
          CustomToast.error(
              message:
                  "An error occurred. Please try again later.Code : ${err.response?.statusCode}.");
        } else {
          CustomToast.error(
              message: err.response?.data[ApiConstant.error] ??
                  "An error occurred. Please try again later.Code : ${err.response?.statusCode}.");
        }
      }
    }

    super.onError(err, handler);
  }
}
