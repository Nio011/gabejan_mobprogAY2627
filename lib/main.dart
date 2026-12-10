
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'screens/home_screen.dart';
import 'screens/newsfeed_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const GabejanFacebook());
}

class GabejanFacebook extends StatelessWidget {
  const GabejanFacebook({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Facebook Replication',

          // Material localization support
          supportedLocales: const [
            Locale('en', 'US'),
          ],

          // App navigation
          initialRoute: '/home',

          routes: {
            '/home': (context) => const HomeScreen(),
            '/newsfeed': (context) => const NewsFeedScreen(),
            '/profile': (context) => const ProfileScreen(),
          },
        );
      },
    );
  }
}
