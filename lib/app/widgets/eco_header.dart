import 'package:flutter/material.dart';

class EcoHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  final Widget? right;

  const EcoHeader({
    super.key,
    required this.title,
    this.onBack,
    this.right,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (onBack != null)
          _circleIcon(
            icon: Icons.arrow_back_ios_new_rounded,
            onTap: onBack!,
          )
        else
          const SizedBox(width: 44),
        const Spacer(),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.1,
          ),
        ),
        const Spacer(),
        right ?? const SizedBox(width: 44),
      ],
    );
  }

  static Widget _circleIcon({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.30),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.black87),
      ),
    );
  }
}
