import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/task_controller.dart';
import '../../design_system/design_system.dart';
import '../../routes/app_routes.dart';
import '../widgets/summary_card.dart';
import '../widgets/task_card.dart';

class Beranda extends StatelessWidget {
  final TaskController taskController = Get.put(TaskController());

  Beranda({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DesignSystem.backgroundColor,
      appBar: AppBar(
        backgroundColor: DesignSystem.backgroundColor,
        elevation: 0,
        title: Text(
          'Tugas Besar',
          style: DesignSystem.titleStyle.copyWith(
            color: DesignSystem.textColor,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.toNamed(AppRoutes.daftarTugas),
            child: Text(
              'Daftar Tugas',
              style: TextStyle(
                color: DesignSystem.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: taskController.refreshTasks,
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(DesignSystem.cardPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Summary Cards
              Obx(
                () => Row(
                  children: [
                    Expanded(
                      child: SummaryCard(
                        title: 'Total Tugas',
                        value: '${taskController.allTasks.length}',
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: SummaryCard(
                        title: 'Selesai',
                        value:
                            '${taskController.allTasks.where((t) => t.status == 'SELESAI').length}',
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 32),

              // Tugas Terdekat Section
              Text(
                'Tugas Terdekat',
                style: DesignSystem.sectionStyle.copyWith(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 16),

              Obx(() {
                if (taskController.isLoading.value) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                final upcomingTasks = taskController.allTasks
                    .where((t) => t.status != 'SELESAI')
                    .take(3)
                    .toList();

                if (upcomingTasks.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: Text(
                        'Tidak ada tugas',
                        style: DesignSystem.bodyStyle,
                      ),
                    ),
                  );
                }

                return Column(
                  children: upcomingTasks
                      .map((task) => TaskCard(task: task))
                      .toList(),
                );
              }),

              SizedBox(height: 24),

              // Tambah Tugas Button
              SizedBox(
                width: double.infinity,
                height: DesignSystem.buttonHeight,
                child: ElevatedButton(
                  onPressed: () => Get.toNamed(AppRoutes.tambahTugas),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: DesignSystem.primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        DesignSystem.borderRadius,
                      ),
                    ),
                  ),
                  child: Text('Tambah Tugas', style: DesignSystem.buttonStyle),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
