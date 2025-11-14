import 'dart:developer';

import 'package:dio/dio.dart' as dio;
import 'package:dio/dio.dart';
import 'package:emmet/Modules/Auth/bloc/models/user_model.dart';
import 'package:emmet/services/network/shared_preference.dart';
import 'package:emmet/utils/app_color.dart';
import 'package:emmet/utils/enums.dart';
import 'package:emmet/utils/utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import '../../../../services/network/firbase_phone_login.dart';

import '../../../../services/network/firebase_messaging_service.dart';
import '../../../../services/network/social_login_service.dart';
import '../../../../utils/app_constant.dart';
import '../models/create_profile_model.dart';
import '../models/login_model.dart';
import '../models/otp_verifiaction_model.dart';
import '../models/social_query_model.dart';
import '../repository/auth_repo.dart';

class AuthProvider extends ChangeNotifier {
  String? userId;
  //----------------------------------------------------------------//
  final AuthRepo _authRepo;
  final LoginWithPhoneService _loginWithPhoneService;
  AuthProvider(this._authRepo, this._loginWithPhoneService);
  //---------------AUTH STATES --------------------------------//
  States _loginStates = States.init;
  States get loginState => _loginStates;

  States _otpStates = States.init;
  States get otpState => _otpStates;

  States _verifyResendOtpStates = States.init;
  States get verifyResendOtpState => _verifyResendOtpStates;

  States _createProfileStates = States.init;
  States get createProfileState => _createProfileStates;

  States _updateProfileStates = States.init;
  States get updateProfileState => _updateProfileStates;

  States _deleteAccountState = States.init;
  States get deleteAccountState => _deleteAccountState;

  States _logoutStates = States.init;
  States get logoutState => _logoutStates;

  States _socialState = States.init;
  States get socialState => _socialState;

  States _socialAppleState = States.init;
  States get socialAppleState => _socialAppleState;

  States _phoneState = States.init;
  States get phoneState => _phoneState;
  //---------------- models --------------------------------//
  UserModel? _userdata;
  UserModel? get userdata => _userdata!;
  initState() {
    _loginStates = States.init;
    _otpStates = States.init;
    _createProfileStates = States.init;
    _updateProfileStates = States.init;
    _logoutStates = States.init;
    _verifyResendOtpStates = States.init;

    _phoneState = States.init;
    _socialState = States.init;
    _socialAppleState = States.init;
    _deleteAccountState = States.init;

    // notifyListeners();
  }

  login(LoginModel? loginModel) async {
    try {
      _loginChangeState(States.loading);
      Response? response = await _authRepo.loginIAuthentication(
        loginModel!.toJson(),
      );

      try {
        debugPrint("id${response!.data["data"]["_id"]}");
        userId = response.data["data"]["_id"].toString();
        // SharedPreference().setBearerToken(
        //     token: UserModel.fromJson(response?.data).bearerToken);
        // SharedPreference().setUser(user: response.toString());
        // _userdata = UserModel.fromJson(response?.data);
        _loginChangeState(States.success);
      } catch (e) {
        _loginChangeState(States.failure);
        Utils.showToast(message: response?.statusMessage);
      }
    } on DioException catch (_) {
      _loginChangeState(States.failure);
    }
  }

  otpVerify(OtpVerificationModel? otpVerificationModel) async {
    try {
      _otpChangeState(States.loading);
      Response? response = await _authRepo.otpVerificationIAuthentication(
        otpVerificationModel!.toJson(),
      );
      debugPrint(response!.data["data"]["user_authentication"]);
      try {
        SharedPreference().setBearerToken(
          token: response.data["data"]["user_authentication"],
        );
        SharedPreference().setUser(user: response.toString());
        _userdata = UserModel.fromJson(response.data);
        _otpChangeState(States.success);
      } catch (e) {
        _otpChangeState(States.failure);
        Utils.showToast(message: response.statusMessage);
      }
    } on DioException catch (_) {
      _otpChangeState(States.failure);
    }
  }

  verifyResendOtp(OtpVerificationModel? resendOtpVerification) async {
    try {
      _verifyResendOtpChangeState(States.loading);
      Response? response = await _authRepo.resendOtpVerificationIAuthentication(
        resendOtpVerification!.toJson(),
      );
      try {
        _verifyResendOtpChangeState(States.success);
      } catch (e) {
        _verifyResendOtpChangeState(States.failure);
        Utils.showToast(message: response!.statusMessage);
      }
    } on DioException catch (_) {
      _verifyResendOtpChangeState(States.failure);
    }
  }

  createProfile(CreateProfileModel? createProfileModel) async {
    try {
      _createProfileChangeState(States.loading);

      var map = createProfileModel!.toJson();
      if (createProfileModel.userImage != null) {
        map["user_image"] =
            createProfileModel.userImage != null
                ? await dio.MultipartFile.fromFile(
                  createProfileModel.userImage!,
                )
                : null;
      } else {
        // map["user_image"] = createProfileModel!.userImage;
      }
      Response? response = await _authRepo.createProfileIAuthentication(
        dio.FormData.fromMap(map),
      );
      debugPrint(response!.data["data"]["user_authentication"]);
      try {
        SharedPreference().setBearerToken(
          token: response.data["data"]["user_authentication"],
        );
        SharedPreference().setUser(user: response.toString());
        _userdata = UserModel.fromJson(response.data);
        _createProfileChangeState(States.success);
      } catch (e) {
        _createProfileChangeState(States.failure);
        Utils.showToast(message: response.statusMessage);
      }
    } on DioException catch (_) {
      _createProfileChangeState(States.failure);
    }
  }

  updateProfile(CreateProfileModel? updateProfileModel) async {
    try {
      _updateProfileChangeState(States.loading);

      var map = updateProfileModel!.toJson();
      if (updateProfileModel.userImage != null) {
        map["user_image"] =
            updateProfileModel.userImage != null
                ? await dio.MultipartFile.fromFile(
                  updateProfileModel.userImage!,
                )
                : null;
      } else {
        // map["user_image"] = null;
      }
      Response? response = await _authRepo.updateIAuthentication(
        dio.FormData.fromMap(map),
      );
      debugPrint(response!.data["data"]["user_authentication"]);
      try {
        SharedPreference().setBearerToken(
          token: response.data["data"]["user_authentication"],
        );
        SharedPreference().setUser(user: response.toString());
        _userdata = UserModel.fromJson(response.data);
        _updateProfileChangeState(States.success);
      } catch (e) {
        _updateProfileChangeState(States.failure);
        Utils.showToast(message: response.statusMessage);
      }
    } on DioException catch (_) {
      _updateProfileChangeState(States.failure);
    }
  }

  deleteAccount() async {
    try {
      _deleteAccountChangeState(States.loading); //--- (STEP 5) ---//
      Response? response = await _authRepo.deleteAccountIAuthentication({});

      try {
        SharedPreference().clear();
        _deleteAccountChangeState(States.success);
      } catch (e) {
        _deleteAccountChangeState(States.failure);
        initState();
        Utils.showToast(message: response!.statusMessage);
      }
    } on DioException catch (_) {
      _deleteAccountChangeState(States.failure);
      initState();
    }
  }

  signInWithGoogle() async {
    log("login with gmail function------------");
    Response? response;
    try {
      GoogleSignInAccount? user =
          await SocialLoginService().handleGoogleSignIn();
      debugPrint(user?.email);
      if (user?.email != null && user!.email.isNotEmpty) {
        _socialChangeState(States.loading);
        response = await _authRepo.socialSignIn(
          SocialQueryModel(
            userSocialToken: user.id,
            userDeviceToken: await FirebaseMessagingService().getToken(),
            userDeviceType: Platform.isAndroid ? "Android" : "Ios",
            // : user.email.toString(),
            role: AppConstant.is_agent ? "agent" : "user",
            userSocialType: 'google',
          ),
        );
      }

      if (user?.email != null && user!.email.isNotEmpty) {
        debugPrint("Google User here: $user");

        log("email -----------------------${user.email}");

        setUser(response!.data);

        SharedPreference().setBearerToken(
          token: response.data["data"]["user_authentication"],
        );
        SharedPreference().setUser(user: response.toString());
        _userdata = UserModel.fromJson(response.data);
        Utils.showToast(message: "Signed in successfully");
        _socialChangeState(States.success);
        SocialLoginService().logout();
      } else {
        Utils.showToast(message: "Sign in failed");
        // SocialLoginService().logout();
        _socialChangeState(States.failure);
        initState();
      }
    } on DioException catch (error) {
      debugPrint("Google Sign In Exception: $error");
      SocialLoginService().logout();
      _socialChangeState(States.failure);
      initState();
      Utils.showToast(message: response!.statusMessage);
    }
  }

  socialSignIn({
    String? phonenumber,
    String? countryCode,
    String? verificationId,
    User? user,
    String? verificationCode,
  }) async {
    log("login with phone function------------");
    try {
      _socialChangeState(States.loading);
      // AuthCredential _credential = PhoneAuthProvider.credential(
      //     verificationId: verificationId!, smsCode: verificationCode!);
      // _userCredential = await _firebaseAuth.signInWithCredential(_credential);

      // user = _userCredential?.user;

      // if (user != null) {
      // await _firebaseUserSignOut();
      log("user-------------------${user?.uid}");
      String token = await FirebaseMessagingService().getToken() ?? "";
      log("token----------------$token}");

      Response? response = await _authRepo.socialSignIn(
        SocialQueryModel(
          userSocialToken: user!.uid,
          userDeviceToken: await FirebaseMessagingService().getToken(),
          userDeviceType: Platform.isAndroid ? "Android" : "Ios",
          role: AppConstant.is_agent ? "agent" : "user",
          userSocialType: 'phone',
          phoneNumber: '$phonenumber',
        ),
      );

      log("response ----------------${response!.data}");
      setUser(response.data);
      SharedPreference().setUser(user: response.toString());
      SharedPreference().setBearerToken(
        token: response.data["data"]["user_authentication"],
      );

      // Fluttertoast.showToast(msg: "Signed in succefully");
      _socialChangeState(States.success);
      //}
    } on FirebaseAuthException catch (e) {
      debugPrint('Failed with error code: ${e.code}');
      _socialChangeState(States.failure);

      // Fluttertoast.showToast(msg: e.message ?? "");
    } catch (error) {
      _socialChangeState(States.failure);
      // Fluttertoast.showToast(msg: error.toString());
    }
  }

  Future<AuthorizationCredentialAppleID?> signInWithApple() async {
    try {
      _appleChangeState(States.loading);
      AuthorizationCredentialAppleID? user =
          await SocialLoginService().appleSignIn();
      if (user != null) {
        Response? response = await _authRepo.socialSignIn(
          SocialQueryModel(
            userSocialToken: user.userIdentifier,
            userDeviceToken: await FirebaseMessagingService().getToken(),
            userDeviceType: Platform.isAndroid ? "Android" : "Ios",
            // userEmail: user.email,
            role: AppConstant.is_agent ? "agent" : "user",
            userSocialType: 'apple',
          ),
        );
        // profile.value!.email = user.email;

        log("email -----------------------${user.email}");
        setUser(response!.data);

        SharedPreference().setBearerToken(
          token: response.data["data"]["user_authentication"],
        );
        SharedPreference().setUser(user: response.toString());
        _userdata = UserModel.fromJson(response.data);
        Utils.showToast(message: "Signed in succefully");
        _appleChangeState(States.success);
      } else {
        Utils.showToast(message: "Sign in failed");
        _appleChangeState(States.failure);
      }
      // _socialLoginChangeState(States.success);
    } on DioException catch (error) {
      log(error.message.toString());
      _appleChangeState(States.failure);
    }
    return null;
  }

  ///-------------------- Phone Authentication Sign In -------------------- ///
  void loginwithphone({
    required BuildContext context,
    String? phoneNumber,
    String? countrycode,
  }) {
    _loginWithPhoneService.signInWithPhone(
      countrycode: countrycode ?? '+1',
      context: context,
      phoneNumber: '$countrycode$phoneNumber',
      // phoneNumber: userPhoneNo ?? "",
      setProgressBar: () {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.RED_COLOR),
            );
          },
        );
      },
      cancelProgressBar: () {
        Navigator.of(context);
      },
    );
  }

  // LOGOUT
  logout() async {
    try {
      _logoutChangeState(States.loading); //--- (STEP 5) ---//
      Response? response = await _authRepo.logoutIAuthentication({});

      try {
        _logoutChangeState(States.success);
        SharedPreference().clear();
      } catch (e) {
        _logoutChangeState(States.failure);
        initState();
        Utils.showToast(message: response!.statusMessage);
      }
    } on DioException catch (_) {
      _logoutChangeState(States.failure);
      initState();
    }
  }

  setUser(Map<String, dynamic> user) {
    _userdata = UserModel.fromJson(user);
    log("userdata----------------------${userdata?.data?.toJson()}");
  }

  _loginChangeState(States state) {
    _loginStates = state;
    notifyListeners();
  }

  _otpChangeState(States state) {
    _otpStates = state;
    notifyListeners();
  }

  _verifyResendOtpChangeState(States state) {
    _verifyResendOtpStates = state;
    notifyListeners();
  }

  _createProfileChangeState(States state) {
    _createProfileStates = state;
    notifyListeners();
  }

  _updateProfileChangeState(States state) {
    _updateProfileStates = state;
    notifyListeners();
  }

  _deleteAccountChangeState(States state) {
    _deleteAccountState = state;
    notifyListeners();
  }

  _logoutChangeState(States state) {
    _logoutStates = state;
    notifyListeners();
  }

  _socialChangeState(States state) {
    _socialState = state;
    notifyListeners();
  }

  _appleChangeState(States state) {
    _socialAppleState = state;
    notifyListeners();
  }
}
