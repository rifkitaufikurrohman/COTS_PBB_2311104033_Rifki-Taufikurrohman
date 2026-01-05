import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../design_system/design_system.dart';
import '../../models/task_model.dart';
import '../../routes/app_routes.dart';

class TaskCard extends StatelessWidget {
  final TaskModel task;

  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    Color statusColor = _getStatusColor(task.status);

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
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(task.title, style: DesignSystem.sectionStyle),
                    SizedBox(height: 4),
                    Text(task.course ?? '', style: DesignSystem.captionStyle),
                    SizedBox(height: 8),
                    Text(
                      'Deadline: ${task.deadline ?? '-'}',
                      style: DesignSystem.captionStyle,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 12),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  task.status,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
              SizedBox(width: 8),
              Icon(Icons.chevron_right, color: DesignSystem.mutedColor),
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
}
