import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'page_screen.dart';
import 'tab_screen.dart';
import 'theme_screen.dart';

final themeMode = ValueNotifier(ThemeMode.light);
final themeIndex = ValueNotifier(0);
final themeSeeds = [Colors.grey, Colors.blue, Colors.green];

ThemeData makeTheme(Brightness brightness) {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: themeSeeds[themeIndex.value],
      brightness: brightness,
      dynamicSchemeVariant: themeIndex.value == 0
          ? DynamicSchemeVariant.monochrome
          : DynamicSchemeVariant.tonalSpot,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
  );
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(
    ListenableBuilder(
      listenable: Listenable.merge([themeMode, themeIndex]),
      builder: (context, child) => MaterialApp(
        theme: makeTheme(Brightness.light),
        darkTheme: makeTheme(Brightness.dark),
        themeMode: themeMode.value,
        home: PageScreen(),
      ),
    ),
  );
}

final pages = [PageScreen(), TabScreen(), ThemeScreen()];

class NavBar extends StatelessWidget {
  NavBar({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: index,
      onTap: (i) {
        if (i == index) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => pages[i]),
        );
      },
      items: [
        BottomNavigationBarItem(
          icon: index == 0
              ? Icon(Icons.view_carousel)
              : Hero(tag: 'nav0', child: Icon(Icons.view_carousel)),
          label: 'PageView',
        ),
        BottomNavigationBarItem(
          icon: index == 1
              ? Icon(Icons.tab)
              : Hero(tag: 'nav1', child: Icon(Icons.tab)),
          label: 'TabBar',
        ),
        BottomNavigationBarItem(
          icon: index == 2
              ? Icon(Icons.palette)
              : Hero(tag: 'nav2', child: Icon(Icons.palette)),
          label: '테마',
        ),
      ],
    );
  }
}
