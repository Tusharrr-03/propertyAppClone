
import 'package:flutter/material.dart';
import 'package:NG.APP.Property/app_utils/helpers/colors.dart';

Widget text(
    String text, {
      double fontSize = 14.0,
      Color textColor = blackColor,
      String fontFamily = 'Roboto',
      FontWeight fontWeight = FontWeight.normal,
      FontStyle fontStyle = FontStyle.normal,
      TextAlign textAlign = TextAlign.center,
      bool isCentered = false,
      int maxLine = 200,
      bool lineThrough = false,
      double latterSpacing = 0.0,
      bool textAllCaps = false,
      bool isLongText = false,
    }) {
  return Text(
    textAllCaps ? text.toUpperCase() : text,
    textAlign: isCentered ? TextAlign.center : TextAlign.start,
    maxLines: isLongText ? null : maxLine,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(
      color: textColor,
      fontFamily: fontFamily,
      fontSize: fontSize,
      fontWeight: fontWeight,
      fontStyle: fontStyle,
      decoration: lineThrough ? TextDecoration.underline : TextDecoration.none,
      // height: 1.5,
      letterSpacing: latterSpacing,
    ),
  );
}

class CommonButton extends StatelessWidget {
  final String text;
  final String fontFamily;
  final VoidCallback onPressed;
  final FontWeight fontWeight;
  final Color color;
  final Color textColor;
  final double fontSize;
  final EdgeInsetsGeometry padding;
  final BorderRadiusGeometry borderRadius;

  const CommonButton({
    Key? key,
    required this.text,
    required this.onPressed,
    required this.fontFamily,
    required this.fontWeight,
    this.color = Colors.blue,
    this.textColor = Colors.white,
    this.fontSize = 16.0,
    this.padding = const EdgeInsets.symmetric(vertical: 12.0, horizontal: 20.0),
    this.borderRadius = const BorderRadius.all(Radius.circular(8.0)),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: textColor,
        padding: padding,
        elevation: 20,
        shadowColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: borderRadius),
      ),
      onPressed: onPressed,
      child: Text(text, style: TextStyle(fontSize: fontSize)),
    );
  }
}

class CommonIconButton extends StatelessWidget {
  final Icon icon;
  final VoidCallback onPressed;
  final double size;
  final Color color;

  const CommonIconButton({
    Key? key,
    required this.icon,
    required this.onPressed,
    required this.size,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: icon,
      color: color,
      iconSize: size,
    );
  }
}
