import 'package:flutter/material.dart';
import '../../utils/constants.dart';

class SkillTag extends StatelessWidget {
  final String name;
  const SkillTag({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: kBackgroundColor.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        name,
        style: const TextStyle(color: kPrimaryColor, fontSize: 13, fontWeight: FontWeight.w500),
      ),
    );
  }
}