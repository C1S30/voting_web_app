import 'package:flutter/material.dart';

class AuthButton extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  void Function()? onPressed;
  IconData? actionIcon;

  AuthButton({
    super.key, 
    required this.text, 
    required this.backgroundColor, 
    required this.textColor,
    this.onPressed,
    this.actionIcon
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: MaterialButton(
        padding: EdgeInsets.symmetric(vertical: 20),
        onPressed: onPressed,
        color: backgroundColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(text, style: TextStyle(color: textColor, fontSize: 23)),
            if (actionIcon != null) Icon(actionIcon,
                color: textColor)
          ],
        ),
      ),
    );
  }
}
