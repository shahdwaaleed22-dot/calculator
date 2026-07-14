import 'package:flutter/material.dart';
import 'calculator_colors.dart';

class ButtonCalculator extends StatelessWidget {
  String text;
  Color? background;
  Color? backgroundTextColor;
  int? flex;
  Function onButton;
  bool icons;
  ButtonCalculator({
    required this.text,
    this.background,
    this.backgroundTextColor,
    this.flex,
    required this.onButton,
    this.icons = false,
  });
  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex ??= 1,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: FloatingActionButton(
          backgroundColor: background ?? CalculatorColors.darkGreyColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          onPressed: () {
            onButton(text);
          },

          child: icons
              ? Icon(
                  Icons.backspace_rounded,
                  color: CalculatorColors.whiteColor,
                )
              : Text(
                  text,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w500,
                    color:
                        backgroundTextColor ?? CalculatorColors.lightBlueColor,
                  ),
                ),
        ),
      ),
    );
  }
}
