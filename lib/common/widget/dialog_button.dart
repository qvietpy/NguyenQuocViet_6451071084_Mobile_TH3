import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class DialogButton extends StatelessWidget {
  final String text;
  final bool isOutlined;
  final VoidCallback onPressed;

  const DialogButton({
    super.key,
    required this.text,
    this.isOutlined = false,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    if (isOutlined) {
      return OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: kPrimaryColor),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          minimumSize: const Size(0, 40),
        ),
        onPressed: onPressed,
        child: Text(text, style: const TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold)),
      );
    }
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: kPrimaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        minimumSize: const Size(0, 40),
      ),
      onPressed: onPressed,
      child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }
}