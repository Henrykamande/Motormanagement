import 'package:flutter/material.dart';

class Totals extends StatelessWidget {
  final String totalValue;
  final String textValue;
  final Color? backColor;
  final Color? textColor;
  final double contianerHeight;
  final double? contianerWidth;

  Totals(
      {required this.totalValue,
      required this.textValue,
      required this.backColor,
      required this.textColor,
      required this.contianerHeight,
      this.contianerWidth});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      height: contianerHeight, // Make sure height and width are equal
      width: contianerWidth, // Make sure height and width are equal
      decoration: BoxDecoration(
        color: backColor,
        // border: Border.all(
        //   width: 2.0,
        // ),
        borderRadius:
            BorderRadius.circular(contianerHeight / 2), // Half of the height
        // gradient: const LinearGradient(
        //     colors: [Colors.indigo, Colors.blueAccent]),
        boxShadow: const [
          BoxShadow(
              color: Colors.grey, blurRadius: 2.0, offset: Offset(2.0, 2.0)),
        ],
      ),

      child: Column(
        mainAxisSize:
            MainAxisSize.min, // Minimize the column size to fit its content
        mainAxisAlignment: MainAxisAlignment.center, // Center vertically
        crossAxisAlignment: CrossAxisAlignment.center, // Center horizontally
        children: [
          Center(
            child: Text(
              textValue,
              style: TextStyle(fontSize: 18, color: textColor),
            ),
          ),
          Center(
            child: Text(
              totalValue.toString(),
              style: TextStyle(fontSize: 18, color: textColor),
            ),
          ),
        ],
      ),
    );
  }
}
