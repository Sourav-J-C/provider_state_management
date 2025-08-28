import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_state_management/controller/colorscrn_controller.dart';

class ColorScrn extends StatelessWidget {
  const ColorScrn({super.key});

  @override
  Widget build(BuildContext context) {
    final screenState = context.watch<ColorscrnController>();

    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List.generate(
          screenState.myColors.length,
          (index) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: InkWell(
              onTap: () {},
              child: Container(
                color: screenState.myColors[index],
                height: 50,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
