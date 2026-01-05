import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/task_controller.dart';
import '../../design_system/design_system.dart';
import '../../models/task_model.dart';

class DetailTugas extends StatelessWidget {
  final TaskController taskController = Get.find();
  final noteController = TextEditingController();
  final RxBool isCompleted = false.obs;

  DetailTugas({super.key});

  @override
  Widget build(BuildContext context) {
    final TaskModel task = Get.arguments;
    noteController.text = task.note ?? '';
    isCompleted.value = task.isDone;

    return Scaffold(
      backgroundColor: DesignSystem.backgroundColor,
      appBar: AppBar(
        backgroundColor: DesignSystem.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: DesignSystem.textColor),
          onPressed: () => Get.back(),
        ),
        title: Text(
          'Detail Tugas',
          style: DesignSystem.titleStyle.copyWith(
            color: DesignSystem.textColor,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              // Navigate to edit page atau toggle edit mode
            },
            child: Text(
              'Edit',
              style: TextStyle(
                color: DesignSystem.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(DesignSystem.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul Tugas
            Text('Judul Tugas', style: DesignSystem.captionStyle),
            SizedBox(height: 8),
            Text(
              task.title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: DesignSystem.textColor,
              ),
            ),

            SizedBox(height: 24),

            // Mata Kuliah
            Text('Mata Kuliah', style: DesignSystem.captionStyle),
            SizedBox(height: 8),
            Text(task.course ?? '-', style: DesignSystem.bodyStyle),

            SizedBox(height: 24),

            // Deadline
            Text('Deadline', style: DesignSystem.captionStyle),
            SizedBox(height: 8),
            Text(_formatDate(task.deadline), style: DesignSystem.bodyStyle),

            SizedBox(height: 24),

            // Status
            Text('Status', style: DesignSystem.captionStyle),
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: _getStatusColor(task.status),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                task.status,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),

            SizedBox(height: 32),

            // Penyelesaian Section
            Text(
              'Penyelesaian',
              style: DesignSystem.sectionStyle.copyWith(fontSize: 18),
            ),
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: DesignSystem.borderColor),
                ),
              ),
              child: Obx(
                () => Row(
                  children: [
                    Checkbox(
                      value: isCompleted.value,
                      onChanged: (value) {
                        isCompleted.value = value ?? false;
                        if (value == true) {
                          taskController.markAsCompleted(task.id!);
                        } else {
                          taskController.markAsRunning(task.id!);
                        }
                      },
                      activeColor: DesignSystem.primaryColor,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tugas sudah selesai',
                            style: DesignSystem.bodyStyle.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Centang jika tugas sudah final.',
                            style: DesignSystem.captionStyle,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 32),

            // Catatan Section
            Text(
              'Catatan',
              style: DesignSystem.sectionStyle.copyWith(fontSize: 18),
            ),
            SizedBox(height: 12),
            Container(
              padding: EdgeInsets.all(DesignSystem.cardPadding),
              width: double.infinity,
              decoration: BoxDecoration(
                color: DesignSystem.surfaceColor,
                borderRadius: BorderRadius.circular(DesignSystem.borderRadius),
                border: Border.all(color: DesignSystem.borderColor),
              ),
              child: Text(
                task.note ?? 'Tidak ada catatan',
                style: DesignSystem.bodyStyle,
              ),
            ),

            SizedBox(height: 32),

            // Simpan Perubahan Button
            SizedBox(
              width: double.infinity,
              height: DesignSystem.buttonHeight,
              child: ElevatedButton(
                onPressed: () {
                  Get.back();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: DesignSystem.primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      DesignSystem.borderRadius,
                    ),
                  ),
                ),
                child: Text(
                  'Simpan Perubahan',
                  style: DesignSystem.buttonStyle,
                ),
              ),
            ),
          ],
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
    if (date == null || date.isEmpty) return '-';
    try {
      final parts = date.split('-');
      if (parts.length == 3) {
        return '${parts[2]} ${_getMonthName(int.parse(parts[1]))} ${parts[0]}';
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
