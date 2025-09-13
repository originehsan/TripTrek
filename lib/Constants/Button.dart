import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  // The text to display on the button
  final String text;
  // The function to call when the button is pressed
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFFFF2B8761), // Background color
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(
        text, // Use the text passed to the constructor
        style: const TextStyle(
          color: Colors.white,
          fontFamily: 'Gabarito',
          fontSize: 20,
        ),
      ),
    );
  }
}
