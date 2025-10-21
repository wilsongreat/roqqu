import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:roqqu/core/config/theme.dart';
import 'package:roqqu/features/dashboard/presentation/views/dashboard_screen.dart';
import 'package:roqqu/features/dashboard/presentation/widgets/dashboard_view.dart';

class RoqquApp extends StatelessWidget {
  const RoqquApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        builder: (BuildContext context, _) {
          return GestureDetector(
            onTap: () {
              FocusScopeNode currentFocus = FocusScope.of(context);
              if (!currentFocus.hasPrimaryFocus &&
                  currentFocus.focusedChild != null) {
                currentFocus.focusedChild!.unfocus();
              }
            },
            child: MaterialApp(
              title: 'Mezosupply',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.dark,
              home: DashboardScreen(),
            ),
          );
        },
      ),
    );
  }
}
