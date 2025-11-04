// ignore_for_file: use_build_context_synchronously, non_constant_identifier_names

import 'dart:async';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:emmet/services/network/listeners.dart';
import 'package:emmet/services/network/shared_preference.dart';
import 'package:emmet/utils/network_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' as g;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../utils/Routes/app_routes.dart';
import '../../utils/app_constant.dart';
import '../../utils/utils.dart';
import 'connectivity_manager.dart';

class DioClient {
  static Dio? _dio;

  static DioClient? _dioClient;

  static ConnectivityManager? _connectivityManager;

  static CancelToken? _cancelToken;

  String BASE_URL = "https://host2.appsstaging.com:3026/api/";
  String IMAGE_URL = "https://host2.appsstaging.com:3026/";

  DioClient._createInstance();

  factory DioClient() {
    if (_dioClient == null) {
      _dioClient = DioClient._createInstance();

      _getDio();

      _connectivityManager = ConnectivityManager();

      _cancelToken ??= CancelToken();
    }
    return _dioClient!;
  }

  static void _getDio() {
    _dio ??= Dio();
    _dio?.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
      ),
    );
  }

  Future<Response?> getRequest({
    String? endPoint,
    Map<String, dynamic>? queryParameters,
    dynamic data,
    ResponseListener? responseListener,
    bool? isHeaderRequire,
    required BuildContext? context,
    bool? isLoader,
    bool? dismissONTap,
  }) async {
    Response? response;

    if (await _connectivityManager!.isInternetConnected()) {
      try {
        /* 
        debugPrint(
            "sending Params: ${BASE_URL + endPoint!}$queryParameters"); */
        response = await _dio?.get(
          endPoint != null ? BASE_URL + endPoint : BASE_URL,
          queryParameters: queryParameters,
          // data: data,
          cancelToken: _cancelToken,
          options: Options(
            headers: _setHeader(isHeaderRequire: isHeaderRequire),
            sendTimeout: const Duration(seconds: 90),
          ),
        );
        validateResponse(
          response: response,
          responseListener: responseListener,
          istoast: false,
          message: true,
        );
      } on DioException catch (e) {
        log(e.toString());
        _onTimeOut(message: e.message, responseListener: responseListener);
        log("Dio Error:${e.response.toString()}");
        _validateException(
          context: context,
          response: e.response,
          message: e.message,
          // onFailure: onFailure,
          // isToast: isToast,
          // isErrorToast: isErrorToast
        );
        log("$endPoint Dio: ${e.message}");
        rethrow;
      }
    } else {
      _noInternetConnection(responseListener: responseListener);
    }

    return response;
  }

  Future<Response?> postRequest({
    String? endPoint,
    dynamic data,
    bool? isHeaderRequire,
    BuildContext? context,
    ResponseListener? responseListener,
    Map<String, dynamic>? queryParameters,
    VoidCallback? onFailure,
    bool isToast = true,
    bool isErrorToast = true,
    bool? isLoader,
    bool? dismissONTap,
  }) async {
    Response? response;
    if (await _connectivityManager!.isInternetConnected()) {
      debugPrint("sending Params: $data");
      try {
        response = await _dio?.post(
          BASE_URL + endPoint!,
          data: data,
          // queryParameters: queryParameters,
          // queryParameters: {
          //   "email":"test2@getnada.com"
          // },
          cancelToken: _cancelToken,
          options: Options(
            headers: _setHeader(isHeaderRequire: isHeaderRequire),
            sendTimeout: const Duration(seconds: 90),
          ),
        );
        validateResponse(
          response: response,
          responseListener: responseListener,
          istoast: true,
          message: true,
        );
      } on TimeoutException catch (e) {
        _onTimeOut(message: e.message, responseListener: responseListener);
        debugPrint("$endPoint TimeOut: ${e.message!}");
      } on DioException catch (e) {
        log("Dio Error:${e.response.toString()}");
        _validateException(
          response: e.response,
          message: e.message,
          onFailure: onFailure,
          context: context,
          isToast: isToast,
          isErrorToast: isErrorToast,
        );
        log("$endPoint Dio: ${e.message}");
        rethrow;
      }
    } else {
      _noInternetConnection(responseListener: responseListener);
    }

    return response;
  }

  Future<Response?> postFileRequest({
    String? endPoint,
    dynamic data,
    ResponseListener? responseListener,
    bool? isHeaderRequire,
    BuildContext? context,
    FormData? formData,
    Map<String, dynamic>? queryParameters,
    VoidCallback? onFailure,
    bool isToast = true,
    bool isErrorToast = true,
    bool? isLoader,
    bool? dismissONTap,
    dynamic map,
  }) async {
    Response? response;
    if (await _connectivityManager!.isInternetConnected()) {
      log("Post Response: ${SharedPreference().getBearerToken()}");
      try {
        response = await _dio?.post(
          BASE_URL + endPoint!,
          // data: map
          // ,
          data: data,
          cancelToken: _cancelToken,
          options: Options(
            headers: _setHeader(isHeaderRequire: isHeaderRequire),
            sendTimeout: const Duration(seconds: 90),
          ),
        );
        log("Post Response: $response");
      } on TimeoutException catch (e) {
        _onTimeOut(message: e.message, responseListener: responseListener);
        debugPrint("$endPoint TimeOut: ${e.message!}");
      } on DioException catch (e) {
        log("Dio Error:${e.response.toString()}");
        _validateException(
          response: e.response,
          message: e.message,
          onFailure: onFailure,
          context: context,
          isToast: isToast,
          isErrorToast: isErrorToast,
        );
        log("$endPoint Dio: ${e.message}");
        rethrow;
      }
    } else {
      _noInternetConnection(responseListener: responseListener);
    }

    return response;
  }

  ////////////////// Put Request /////////////////////////
  Future<Response?> putRequest({
    required BuildContext? context,
    required String endPoint,
    // Map<String, dynamic>? queryParameters,
    dynamic map,
    VoidCallback? onFailure,
    ResponseListener? responseListener,
    bool isToast = true,
    int connectTimeOut = 20000,
    bool isErrorToast = true,
    required bool isHeaderRequire,
  }) async {
    Response? response;

    if (await _connectivityManager!.isInternetConnected()) {
      try {
        // _dio?.options.connectTimeout = connectTimeOut;
        response = await _dio!.put(
          BASE_URL + endPoint,
          data: map,
          cancelToken: _cancelToken,
          options: Options(
            headers: _setHeader(isHeaderRequire: isHeaderRequire),
            sendTimeout: const Duration(seconds: 20),
          ),
        );
        debugPrint(response.toString());
        validateResponse(
          response: response,
          responseListener: responseListener,
          istoast: true,
          message: true,
        );
      } on TimeoutException catch (e) {
        _onTimeOut(message: e.message, responseListener: responseListener);
        debugPrint("$endPoint TimeOut: ${e.message!}");
      } on DioException catch (e) {
        _validateException(
          response: e.response,
          context: context,
          message: e.message,
          onFailure: onFailure,
          isToast: isToast,
          isErrorToast: isErrorToast,
        );
        debugPrint("$endPoint Dio: ${e.message}");
      }
    } else {
      _noInternetConnection(responseListener: responseListener);
    }

    return response;
  }

  Future<Response?> deleteRequest({
    String? endPoint,
    BuildContext? context,
    Map<String, dynamic>? queryParameters,
    ResponseListener? responseListener,
    bool? isHeaderRequire,
    dynamic deleteId,
    bool? isLoader,
    bool isErrorToast = true,
    VoidCallback? onFailure,
    bool isToast = true,
    bool? dismissONTap,
  }) async {
    Response? response;
    if (await _connectivityManager!.isInternetConnected()) {
      try {
        // debugPrint("abcded" + queryParameters.toString());
        debugPrint(BASE_URL + endPoint! + deleteId);
        response = await _dio!.delete(
          BASE_URL + endPoint + deleteId,
          // queryParameters: queryParameters?['property_id'],
          cancelToken: _cancelToken,
          options: Options(
            headers: _setHeader(isHeaderRequire: isHeaderRequire),
            sendTimeout: const Duration(seconds: 20),
          ),
        );
        debugPrint("respondi$response");
      } on TimeoutException catch (e) {
        _onTimeOut(message: e.message, responseListener: responseListener);
        debugPrint("$endPoint TimeOut: ${e.message!}");
      } on DioException catch (e) {
        _validateException(
          response: e.response,
          context: context,
          message: e.message,
          onFailure: onFailure,
          isToast: isToast,
          isErrorToast: isErrorToast,
        );
        debugPrint("$endPoint Dio: ${e.message}");
        debugPrint("error Dio: ${e.error}");
        rethrow;
      }
    } else {
      _noInternetConnection(responseListener: responseListener);
    }

    return response;
  }

  Future<Response?> deleteAccount({
    String? endPoint,
    BuildContext? context,
    Map<String, dynamic>? queryParameters,
    ResponseListener? responseListener,
    bool? isHeaderRequire,
    dynamic deleteId,
    bool? isLoader,
    bool isErrorToast = true,
    VoidCallback? onFailure,
    bool isToast = true,
    bool? dismissONTap,
  }) async {
    Response? response;
    if (await _connectivityManager!.isInternetConnected()) {
      try {
        debugPrint("abcded$queryParameters");
        response = await _dio!.delete(
          BASE_URL + endPoint!,
          // queryParameters: queryParameters?['property_id'],
          cancelToken: _cancelToken,
          options: Options(
            headers: _setHeader(isHeaderRequire: isHeaderRequire),
            sendTimeout: const Duration(seconds: 20),
          ),
        );
        debugPrint("respondi$response");
      } on TimeoutException catch (e) {
        _onTimeOut(message: e.message, responseListener: responseListener);
        debugPrint("$endPoint TimeOut: ${e.message!}");
      } on DioException catch (e) {
        _validateException(
          response: e.response,
          context: context,
          message: e.message,
          onFailure: onFailure,
          isToast: isToast,
          isErrorToast: isErrorToast,
        );
        debugPrint("$endPoint Dio: ${e.message}");
        debugPrint("error Dio: ${e.error}");
        rethrow;
      }
    } else {
      _noInternetConnection(responseListener: responseListener);
    }

    return response;
  }

  _setHeader({bool? isHeaderRequire}) {
    if (isHeaderRequire == true) {
      String? token = SharedPreference().getBearerToken();
      debugPrint("Bearer token is: $token");
      return {
        'Accept': NetworkStrings.ACCEPT,
        'Authorization': "Bearer $token",
      };
    } else {
      return {'Accept': NetworkStrings.ACCEPT};
    }
  }

  void _validateException({
    Response? response,
    String? message,
    required BuildContext? context,
    bool isToast = true,
    bool isErrorToast = true,
    VoidCallback? onFailure,
  }) {
    debugPrint("exception m agya h ");
    if (onFailure != null) {
      onFailure();
    }

    if (response?.statusCode == NetworkStrings.BAD_REQUEST_CODE) {
      Utils.showToast(
        message: response?.data["message"] ?? NetworkStrings.BAD_REQUEST_CODE,
      );
    } else if (response?.statusCode == NetworkStrings.UNAUTHORIZED_CODE) {
      debugPrint("unauthoirzed user ");
      Utils.showToast(message: response?.data["message"] ?? "");
      SharedPreference().clear();
      AppConstant.is_agent = false;
      g.Get.offAllNamed(Paths.ROLE_SCREEN_ROUTE);
    } else if (response?.statusCode == NetworkStrings.BAD_REQUEST_CODE) {
      Utils.showToast(message: response?.statusMessage ?? message.toString());
    } else if (response?.statusCode == 503) {
      Utils.showToast(message: response?.statusMessage ?? message.toString());
    } else {
      isErrorToast
          ? Utils.showToast(
            message: response?.statusMessage ?? message.toString(),
          )
          : null;
    }
  }

  Future<void> validateResponse({
    Response? response,
    ResponseListener? responseListener,
    bool message = false,
    bool istoast = true,
  }) async {
    Utils().prettyPrintJson(" validateResponse :${response?.data}");
    if (response != null) {
      var jsonResponse = response.data;
      log(" response:$jsonResponse");
      if (jsonResponse != null) {
        if (response.statusCode == NetworkStrings.SUCCESS_CODE) {
          debugPrint("ismein hai : ${response.statusCode}");

          istoast ? Utils.showToast(message: jsonResponse['message']) : null;
          if (jsonResponse['status'] == NetworkStrings.API_SUCCESS_STATUS) {
            if (responseListener != null) {
              log("responseListener.onSuccess");
              responseListener.onSuccess(response: jsonResponse);
            }
          }
          if (jsonResponse['status'] != NetworkStrings.API_SUCCESS_STATUS) {
            if (responseListener != null) {
              log("responseListener.onSuccess");
              responseListener.onFailure(response: jsonResponse);
            }
          } else if (jsonResponse['status'] == null) {
            if (responseListener != null) {
              log("responseListener.onSuccess");
              responseListener.onSuccess(response: jsonResponse);
            }
          } else if (response.statusCode == NetworkStrings.BAD_REQUEST_CODE) {
            if (responseListener != null) {
              log("responseListener.onFailure");
              log(jsonResponse['status'].toString());
              responseListener.onFailure(response: jsonResponse);
            }
          }
        } else {
          debugPrint("200 nh hai @@@@@@@@@@@@@@@@@@@@@@@@@@@@");
          if (responseListener != null) {
            responseListener.onFailure(response: jsonResponse);
          }
          log(response.statusCode.toString());
        }
      }
    }
  }

  void _noInternetConnection({ResponseListener? responseListener}) {
    if (responseListener != null) {
      responseListener.onFailure(response: {});
    }

    Utils.showToast(message: "NO_INTERNET_CONNECTION");
  }

  void _onTimeOut({String? message, ResponseListener? responseListener}) {
    if (responseListener != null) {
      responseListener.onFailure(response: {});
    }
  }
}
