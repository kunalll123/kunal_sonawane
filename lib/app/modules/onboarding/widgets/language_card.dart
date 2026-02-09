import 'package:flutter/material.dart';

class LanguageCard extends StatelessWidget {
  final String flagAsset;
  final String name;
  final bool isSelected;

  const LanguageCard({
    super.key,
    required this.flagAsset,
    required this.name,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected
              ? const Color(0xFFB23AF7)
              : Colors.white.withOpacity(.15),
          width: isSelected ? 1.6 : 1,
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: const Color(0xFFB23AF7).withOpacity(.35),
                  blurRadius: 16,
                ),
              ]
            : [],
      ),

      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(
              flagAsset,
              width: 32,
              height: 32,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          if (isSelected)
            const Icon(Icons.check_circle, color: Color(0xFFB23AF7), size: 22),
        ],
      ),
    );
  }
}
