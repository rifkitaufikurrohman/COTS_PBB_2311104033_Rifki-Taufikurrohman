import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../design_system/design_system.dart';
import '../../models/task_model.dart';
import '../../routes/app_routes.dart';

class TaskListItem extends StatelessWidget {
  final TaskModel task;

  const TaskListItem({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    Color dotColor = _getStatusColor(task.status);

    return Card(
      elevation: 0,
      margin: EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DesignSystem.borderRadius),
        side: BorderSide(color: DesignSystem.borderColor),
      ),
      child: InkWell(
        onTap: () => Get.toNamed(AppRoutes.detailTugas, arguments: task),
        borderRadius: BorderRadius.circular(DesignSystem.borderRadius),
        child: Padding(
          padding: EdgeInsets.all(DesignSystem.cardPadding),
          child: Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(task.title, style: DesignSystem.sectionStyle),
                    SizedBox(height: 4),
                    Text(task.course ?? '', style: DesignSystem.captionStyle),
                  ],
                ),
              ),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _formatDate(task.deadline),
                    style: DesignSystem.captionStyle,
                  ),
                  SizedBox(height: 4),
                  Icon(
                    Icons.chevron_right,
                    color: DesignSystem.mutedColor,
                    size: 20,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'BERJALAN':
        return Color(0xFF3B82F6);
      case 'SELESAI':
        return Color(0xFF10B981);
      case 'TERLAMBAT':
        return DesignSystem.dangerColor;
      default:
        return DesignSystem.mutedColor;
    }
  }

  String _formatDate(String? date) {
    if (date == null || date.isEmpty) return '';
    try {
      final parts = date.split('-');
      if (parts.length == 3) {
        return '${parts[2]} ${_getMonthName(int.parse(parts[1]))}';
      }
      return date;
    } catch (e) {
      return date;
    }
  }

  String _getMonthName(int month) {
    const months = [
      '',
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    return months[month];
  }
}
