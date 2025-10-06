import 'package:flutter/material.dart';

class ExpandableList extends StatefulWidget {
  final String title;
  final List<String> items;

  const ExpandableList({super.key, required this.title, required this.items});

  @override
  State<ExpandableList> createState() => _ExpandableListState();
}

class _ExpandableListState extends State<ExpandableList> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      title: Text(
        widget.title,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      initiallyExpanded: _expanded,
      children: widget.items.map((e) => ListTile(title: Text(e))).toList(),
      onExpansionChanged: (expanded) => setState(() => _expanded = expanded),
    );
  }
}
