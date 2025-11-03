import 'package:dio/dio.dart';

import '../models/social_query_model.dart';

abstract class IAuthentication {
  Future<Response?> loginIAuthentication(Map<String, dynamic>? loginModel);

  Future<Response?> otpVerificationIAuthentication(
      Map<String, dynamic>? otpVerificationModel);
  Future<Response?> resendOtpVerificationIAuthentication(
      Map<String, dynamic>? resendOtpVerificationModel);
  Future<Response?> createProfileIAuthentication(FormData? createProfileModel);
  Future<Response?> updateIAuthentication(FormData? updateProfileModel);
  // Future<Response?> addFamilyIAuthentication(
  //     Map<String, dynamic>? addFamilyModel);
  Future<Response?> logoutIAuthentication(Map<String, dynamic>? logoutModel);
  Future<Response?> deleteAccountIAuthentication(
      Map<String, dynamic>? deleteAccountModel);
  Future<Response?> notificationIAuthentication(
      Map<String, dynamic>? notificationModel);
  Future<Response?> socialSignIn(SocialQueryModel socialLoginModel);
}
