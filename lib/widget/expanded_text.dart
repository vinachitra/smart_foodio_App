import 'package:flutter/material.dart';

class ExpandedText extends StatefulWidget {
  final String text;
  final int maxLines;

  const ExpandedText({super.key, required this.text, this.maxLines = 3});

  @override
  State<ExpandedText> createState() => _ExpandedTextState();
}

class _ExpandedTextState extends State<ExpandedText> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text,
          maxLines: _expanded ? null : widget.maxLines,
          overflow: _expanded ? TextOverflow.visible : TextOverflow.ellipsis,
        ),
        TextButton(
          onPressed: () => setState(() => _expanded = !_expanded),
          child: Text(_expanded ? "Show less" : "Show more"),
        ),
      ],
    );
  }
}
