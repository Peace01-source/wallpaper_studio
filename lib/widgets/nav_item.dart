// widgets/nav_item.dart
import 'package:flutter/material.dart';

class NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  final int selectedIndex;
  final int? hoveredIndex;
  final void Function() onTap;
  final void Function(int?) onHover;

  const NavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.index,
    required this.selectedIndex,
    required this.hoveredIndex,
    required this.onTap,
    required this.onHover,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = selectedIndex == index;
    final bool isHovered = hoveredIndex == index;

    return MouseRegion(
      onEnter: (_) => onHover(index),
      onExit: (_) => onHover(null),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected
                ? Colors.grey.withOpacity(0.25) // Selected state
                : isHovered
                    ? Colors.grey.withOpacity(0.12) // Hovered state
                    : Colors.transparent, // Default state
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: isSelected
                    ? Colors.black
                    : isHovered
                        ? Colors.black87
                        : Colors.black54,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: isSelected
                      ? Colors.black
                      : isHovered
                          ? Colors.black87
                          : Colors.black54,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}