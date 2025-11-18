import 'package:flutter/cupertino.dart';

import '../../../constants/colors.dart';



class BigText extends StatelessWidget {
  Color? color;
  final String text;
  double size;
  TextOverflow overflow;
  final fontWeight;


  BigText({super.key, this.color= AppColors.textColor,
    required this.text,
    this.size =0,
    this.overflow = TextOverflow.ellipsis,
    this.fontWeight = FontWeight.w600,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      overflow: overflow,
      maxLines: 1,
      style: TextStyle(
        fontSize: size==0?28:size,
        fontWeight: fontWeight==FontWeight.w400?fontWeight:fontWeight,

      ),

    );
  }
}
