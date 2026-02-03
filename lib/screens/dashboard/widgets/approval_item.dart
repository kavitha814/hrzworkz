import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ApprovalItem extends StatelessWidget {
  final String label;
  final String? imageUrl;
  final IconData? icon;
  final int? badgeCount;
  final bool isSpecial; // For "View all" or categories

  const ApprovalItem({
    super.key,
    required this.label,
    this.imageUrl,
    this.icon,
    this.badgeCount,
    this.isSpecial = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSpecial
                      ? Colors.white.withOpacity(0.9)
                      : Colors.white,
                  border: Border.all(
                    color: isSpecial ? Colors.orange.shade100 : Colors.white,
                    width: 2,
                  ),
                  image: imageUrl != null
                      ? DecorationImage(
                          image: NetworkImage(imageUrl!),
                          fit: BoxFit.cover,
                        )
                      : null,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: imageUrl == null
                    ? Icon(
                        icon ?? Icons.person,
                        color: Colors.orange.shade800,
                        size: 28,
                      )
                    : null,
              ),
              if (badgeCount != null && badgeCount! > 0)
                Positioned(
                  right: -2,
                  top: -2,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.red.shade600,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: Text(
                      badgeCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.outfit(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: Colors.brown.shade800,
            ),
          ),
        ],
      ),
    );
  }
}
