import 'package:flutter/material.dart';
import '../../design_system/design_system.dart';

class FilterChipWidget extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const FilterChipWidget({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color chipColor = _getChipColor(label);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? chipColor : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? chipColor : DesignSystem.borderColor,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : DesignSystem.textColor,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Color _getChipColor(String label) {
    switch (label) {
      case 'Berjalan':
        return Color(0xFF3B82F6);
      case 'Selesai':
        return Color(0xFF10B981);
      case 'Terlambat':
        return DesignSystem.dangerColor;
      default:
        return DesignSystem.primaryColor;
    }
  }
}
