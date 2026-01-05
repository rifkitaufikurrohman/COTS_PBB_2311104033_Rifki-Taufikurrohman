import 'package:flutter/material.dart';
import '../../design_system/design_system.dart';

class SummaryCard extends StatelessWidget {
  final String title;
  final String value;

  const SummaryCard({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignSystem.borderRadius),
        side: BorderSide(color: DesignSystem.borderColor),
      ),
      child: Padding(
        padding: EdgeInsets.all(DesignSystem.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: DesignSystem.captionStyle),
            SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w700,
                color: DesignSystem.textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
