import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class SocialLoginService {
  GoogleSignIn _googleSignIn = GoogleSignIn();

  Future<GoogleSignInAccount?> handleGoogleSignIn() async {
    try {
      _googleSignIn = GoogleSignIn(scopes: ['email']);

      GoogleSignInAccount? googleSignInAccount = await _googleSignIn.signIn();

      debugPrint("$googleSignInAccount");
      if (googleSignInAccount != null) {
        return googleSignInAccount;
      } else {
        return null;
      }
    } catch (e) {
      log("Error while signing in with google: $e");
    }
    return null;
  }

  Future<AuthorizationCredentialAppleID?> appleSignIn() async {
    try {
      AuthorizationCredentialAppleID? credential =
          await SignInWithApple.getAppleIDCredential(
            scopes: [
              AppleIDAuthorizationScopes.email,
              AppleIDAuthorizationScopes.fullName,
            ],
          );
      log(credential.identityToken.toString());

      log(credential.email.toString());
      return credential;
    } catch (e) {
      log(e.toString());
    }
    return null;
  }

  logout() {
    _googleSignIn.signOut();
  }
}
