import 'package:flutter/material.dart';

class PoweredGemini extends StatelessWidget {
  const PoweredGemini({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Text(
        "Powered by Google Gemini",
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey.shade600,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }
}
