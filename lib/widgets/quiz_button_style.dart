import 'package:flutter/material.dart';

class QuizButton extends StatelessWidget {
  const QuizButton({
    super.key,
    required this.onTap,
    required this.text,
    this.icon,
  });

  final void Function() onTap;
  final String text;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    // return OutlinedButton.icon(
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.white,
        side: BorderSide(color: Colors.white),
        // iconAlignment: IconAlignment.end,
      ),
      onPressed: onTap,
      // label: Text(
      child: Text(
        text,
        style: TextStyle(color: const Color.fromARGB(255, 44, 75, 96)),
      ),
      // icon: Icon(icon, color: Colors.white),
    );
  }
}
