import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:snap_cart/bindings/general_bindings.dart';
import 'package:snap_cart/routes/app_routes.dart';
import 'package:snap_cart/utils/constants/colors.dart';
import 'package:snap_cart/utils/theme/theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      themeMode: ThemeMode.system,
      theme: TAppTheme.lightTheme,
      darkTheme: TAppTheme.darkTheme,
      initialBinding: GeneralBindings(),
      getPages: AppRoutes.pages,

      /// Show Loader or Circular Progress Indicator meanwhile Authentication Repository is deciding to show relevant screen.
      home: SafeArea(child: Scaffold(backgroundColor: TColors.primary, body: Center(child: CircularProgressIndicator(color: Colors.white)))),
    );
  }
}