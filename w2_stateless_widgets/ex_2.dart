import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Container(
        padding: EdgeInsets.only(top: 50),
        child: Center(
          child: Column(
            children: [
              CustomButton(
                label: "Submit",
                icon: Icons.check,
                buttonType: ButtonType.primary,
                iconPosition: IconPosition.left,
              ),
              const SizedBox(height: 20),
              CustomButton(
                label: "Time",
                icon: Icons.timer,
                buttonType: ButtonType.secondary,
                iconPosition: IconPosition.right,
              ),
              const SizedBox(height: 20),
              CustomButton(
                label: "Account",
                icon: Icons.account_box,
                buttonType: ButtonType.disabled,
                iconPosition: IconPosition.right,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

enum ButtonType { primary, secondary, disabled }

enum IconPosition { left, right }

class CustomButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final IconPosition iconPosition;
  final ButtonType buttonType;
  final int font = 16;

  CustomButton({
    super.key,
    required this.label,
    required this.icon,
    this.iconPosition = IconPosition.left,
    this.buttonType = ButtonType.primary,
  });
  @override
  Widget build(BuildContext context) {
    Color textColor = Colors.white;
    late Color backgroundColor;

    switch (buttonType) {
      case ButtonType.primary:
        backgroundColor = Colors.blue;
        break;
      case ButtonType.secondary:
        backgroundColor = Colors.green;
        break;
      case ButtonType.disabled:
        backgroundColor = Colors.grey;
        break;
    }
    return ElevatedButton(
      onPressed: buttonType == ButtonType.disabled ? null : () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        minimumSize: const Size(300, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: iconPosition == IconPosition.left
            ? [
                Icon(icon, color: textColor),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ]
            : [
                Text(
                  label,
                  style: TextStyle(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(icon, color: textColor),
              ],
      ),
    );
  }
}
