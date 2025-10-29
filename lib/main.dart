import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:rironi_mini_mart/firebase_options.dart';
// import 'package:rironi_mini_mart/utils/theme/theme.dart';
import 'app.dart';
import 'data/repositories/authentication_repository.dart';

Future<void> main() async {
  // Ensure widgets are bound
  final WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  // Preserve the splash screen until initialization is done
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // Initialize Firebase with options
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize the AuthenticationRepository
  Get.put(AuthenticationRepository());

  // Initialize local storage
  await GetStorage.init();

  // Remove the splash screen and run the app
  FlutterNativeSplash.remove();
  runApp(const App());
}
