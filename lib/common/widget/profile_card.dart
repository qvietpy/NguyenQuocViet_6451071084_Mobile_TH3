import 'package:flutter/material.dart';
import 'package:buoi3/utils/constants.dart';

class ProfileCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isExpanded;
  final VoidCallback? onPressedActionIcon;
  final VoidCallback? onTapBody;
  final Widget? content;

  const ProfileCard({
    super.key,
    required this.title,
    required this.icon,
    this.isExpanded = false,
    this.onPressedActionIcon,
    this.onTapBody,
    this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kItemColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: GestureDetector(
        onTap: onTapBody,
        behavior: HitTestBehavior.opaque,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: kAccentColor, size: 22),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: kPrimaryColor,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(
                    isExpanded ? Icons.edit_outlined : Icons.add_circle_outline,
                    color: kAccentColor,
                    size: 22,
                  ),
                  onPressed: onPressedActionIcon,
                ),
              ],
            ),
            if (content != null && isExpanded) ...[
              const SizedBox(height: 12),
              content!,
            ]
          ],
        ),
      ),
    );
  }
}