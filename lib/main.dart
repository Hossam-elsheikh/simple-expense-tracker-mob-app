import 'package:flutter/material.dart';
import 'package:expense_tracker/widgets/expenses.dart';
// import 'package:flutter/services.dart'; // for SystemChrome

var KColorsScheme = ColorScheme.fromSeed(
  seedColor: const Color.fromARGB(255, 72, 17, 82),
  primary: const Color.fromARGB(255, 78, 15, 89),
  secondary: const Color.fromARGB(255, 156, 132, 60),
);
var KDarkColorScheme = ColorScheme.fromSeed(
  seedColor: const Color.fromARGB(255, 23, 3, 27),
  brightness: Brightness.dark, // set dark mode
);
void main() {
  // WidgetsFlutterBinding.ensureInitialized(); // ensure binding is initialized
  // SystemChrome.setPreferredOrientations([
  //   DeviceOrientation.portraitUp, // lock orientation to portrait mode
  // ]).then((fn) {
    runApp(
      MaterialApp(
        theme: ThemeData().copyWith(
          colorScheme: KColorsScheme,
          appBarTheme: const AppBarTheme().copyWith(
            backgroundColor: KColorsScheme.onPrimaryContainer,
            foregroundColor: KColorsScheme.primaryContainer,
          ),
          cardTheme: CardThemeData().copyWith(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 1,
            color: KColorsScheme.secondaryContainer,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: KColorsScheme.primaryContainer,
            ),
          ),
          textTheme: ThemeData().textTheme.copyWith(
            titleLarge: TextStyle(
              fontWeight: FontWeight.bold,
              color: KColorsScheme.onSecondaryContainer,
              fontSize: 18,
            ),
          ),
        ),

        darkTheme: ThemeData.dark().copyWith(
          colorScheme: KDarkColorScheme,
          cardTheme: CardThemeData().copyWith(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 1,
            color: KDarkColorScheme.secondaryContainer,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: KDarkColorScheme.primaryContainer,
            ),
          ),
        ),
        themeMode: ThemeMode.dark, // Use system theme mode
        home: const Expenses(),
      ),
    );
  // });
}
