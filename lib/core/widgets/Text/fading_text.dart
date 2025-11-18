import 'package:flutter/material.dart';

class FadingText extends StatelessWidget {

  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color color;
  final TextAlign? textAlign;

  const FadingText({super.key, this.fontSize, this.fontWeight,required this.color, required this.text, this.textAlign});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.fade,
      textAlign: textAlign?? TextAlign.left,
      style: TextStyle(
        fontSize:fontSize,
        fontWeight: fontWeight??FontWeight.w400,
        color: color,

      ),

    );
  }
}
