import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobilnenakit/consts/theme_data.dart';
import 'package:mobilnenakit/providers/products_provider.dart';
import 'package:mobilnenakit/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ProductsProvider())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Prodavnica nakita',
        theme: Styles.themeData(context: context),
        // Omogućava prevlačenje lista i mišem (kada se aplikacija pokrene u browseru).
        scrollBehavior: const MaterialScrollBehavior().copyWith(
          dragDevices: {
            PointerDeviceKind.touch,
            PointerDeviceKind.mouse,
            PointerDeviceKind.trackpad,
          },
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
