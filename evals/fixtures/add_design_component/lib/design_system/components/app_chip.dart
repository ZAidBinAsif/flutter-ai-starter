import 'package:flutter/material.dart';

class AppChip extends StatelessWidget {
  const AppChip({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      child: Chip(label: Text(label)),
    );
  }
}
