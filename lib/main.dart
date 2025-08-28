import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_state_management/controller/colorscrn_controller.dart';
import 'package:provider_state_management/controller/counter_scrn_controller.dart';
import 'package:provider_state_management/view/counter_scrn/counter_scrn.dart';

void main(List<String> args) {
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(
      create: (context) => CounterScrnController(),
      child: MyApp(),
    ),
    ChangeNotifierProvider(
      create: (context) => ColorscrnController(),
      child: MyApp(),
    )
  ]));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CounterScrn(),
    );
  }
}
