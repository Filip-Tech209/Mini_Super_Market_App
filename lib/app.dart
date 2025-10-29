import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:rironi_mini_mart/bindings/general_bindings.dart';
import 'package:rironi_mini_mart/utils/constants/colors.dart';
import 'package:rironi_mini_mart/utils/theme/theme.dart';

// use this class to setup themes, initial binding etc

class App extends StatelessWidget{
  const App({super.key});

  @override
    Widget build(BuildContext context){
      return GetMaterialApp(
        themeMode:  ThemeMode.system,
        theme: TAppTheme.lightTheme,
        darkTheme: TAppTheme.darkTheme,
        initialBinding: GeneralBindings(),

        // show loader or circular progress indicator as auth repo is deciding to show relevant screen.
        home: const Scaffold(backgroundColor: TColors.primary, body: Center(child: CircularProgressIndicator(color: Colors.white))),
      );
    }
  }
