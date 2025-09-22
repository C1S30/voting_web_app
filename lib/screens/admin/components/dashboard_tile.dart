import 'package:flutter/material.dart';

class DashboardTile extends StatefulWidget {
  final String title;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final Color accentColor;
  final Color primaryColor;

  const DashboardTile({super.key, 
    required this.title,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    required this.accentColor,
    required this.primaryColor,
  });

  @override
  State<DashboardTile> createState() => _DashboardTileState();
}

class _DashboardTileState extends State<DashboardTile> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isSelected = widget.isSelected;

    final iconColor = isSelected
        ? Colors.deepOrange
        : (isDark && isHovered)
            ? Colors.white
            : widget.accentColor;

    final textColor = isSelected
        ? Colors.deepOrange
        : (isDark && isHovered)
            ? Colors.white
            : widget.primaryColor;

    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: Card(
        color: isSelected ? Colors.grey[400] : Colors.grey[300],
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(widget.icon, size: 50, color: iconColor),
              const SizedBox(height: 12),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: isSelected ? 20 : 18,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  color: textColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
