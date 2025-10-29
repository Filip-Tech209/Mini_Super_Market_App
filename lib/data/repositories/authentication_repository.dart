import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:rironi_mini_mart/features/authentication/screens/login/login.dart';
import 'package:rironi_mini_mart/features/authentication/screens/onboarding/onboarding.dart';
import 'package:rironi_mini_mart/features/authentication/screens/signup/verify_email.dart';
import 'package:rironi_mini_mart/navigation_menu.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();

  // variables
  final deviceStorage = GetStorage();
  final _auth = FirebaseAuth.instance;

  // called from main.dart on app launch
  @override
  void onReady() {
    // remove the splash screen
    FlutterNativeSplash.remove();
    // redirect to the appropriate screen
    screenRedirect();
  }

  // Function to show relevant screen
  screenRedirect() async {
    final user= _auth.currentUser;
    if(user != null){
      if(user.emailVerified){
        Get.offAll(()=> const NavigationMenu());
      }else{
        Get.offAll(()=> VerifyEmailScreen(email: _auth.currentUser?.email));
      }
    } else{
      //    local storage
      deviceStorage.writeIfNull('IsFirstTime', true);
      deviceStorage.read('IsFirstTime') != true
          ? Get.offAll(() => const LoginScreen()) // redirect to login screen if not first time
          : Get.offAll(const OnBoardingScreen());  // redirect to onboarding screen if its first time
    }
  }

//  =========================email and password sign-in===========================

// Email Auth - sign in
// Email Auth - register
Future<UserCredential> registerWithEmailAndPassword(String email, String password) async{
    try{
      return await _auth.createUserWithEmailAndPassword(email: email, password: password);
    }on FirebaseAuthException catch (e){
        throw FirebaseAuthException(code: 'Anguka Nayo');
    }on FirebaseException catch (e){
        throw FirebaseException(plugin: 'Anguka Nayo');
    }on FormatException catch (_){
      throw const FormatException();
    }on PlatformException catch (e){
      throw PlatformException(code: 'Anguka Nayo');
    } catch (e){
      throw 'Something went wrong. Please try again';
    }
}
// ReAuthenticate - reAuth user
// Email verification  - Mail verify
  Future<void> sendEmailVerification() async{
    try{
      await _auth.currentUser?.sendEmailVerification();
    }on FirebaseAuthException catch (e){
      throw FirebaseAuthException(code: 'Anguka Nayo');
    }on FirebaseException catch (e){
      throw FirebaseException(plugin: 'Anguka Nayo');
    }on FormatException catch (_){
      throw const FormatException();
    }on PlatformException catch (e){
      throw PlatformException(code: 'Anguka Nayo');
    } catch (e){
      throw 'Something went wrong. Please try again';
    }
  }
// email Authentication - forget password

//  =========================federated identity and social sign-in ===========================
// Google Authentication -  Google
// Facebook authentication - Facebook

//  ========================= ./end Federated identity and social sign-in ===========================
// logoutUser - valid for any authentication
  Future<void> logout() async{
    try{
      await FirebaseAuth.instance.signOut();
      Get.offAll(()=> const LoginScreen());
    }on FirebaseAuthException catch (e){
      throw FirebaseAuthException(code: 'Anguka Nayo');
    }on FirebaseException catch (e){
      throw FirebaseException(plugin: 'Anguka Nayo');
    }on FormatException catch (_){
      throw const FormatException();
    }on PlatformException catch (e){
      throw PlatformException(code: 'Anguka Nayo');
    } catch (e){
      throw 'Something went wrong. Please try again';
    }
  }
// Delete user - remove user auth and firebase account
}
