import 'package:flutter/material.dart';
import 'package:flutter_cots/models/task_model.dart';
import 'package:get/get.dart';
import '../../controllers/task_controller.dart';
import '../../design_system/design_system.dart';
import '../../routes/app_routes.dart';
import '../widgets/task_list_item.dart';
import '../widgets/filter_chip_widget.dart';

class DaftarTugas extends StatelessWidget {
  final TaskController taskController = Get.find();
  final RxString selectedFilter = 'Semua'.obs;
  final RxString searchQuery = ''.obs;

  DaftarTugas({super.key});

  @override
  Widget build(BuildContext context) {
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
          'Daftar Tugas',
          style: DesignSystem.titleStyle.copyWith(
            color: DesignSystem.textColor,
          ),
        ),
        actions: [
          TextButton.icon(
            onPressed: () => Get.toNamed(AppRoutes.tambahTugas),
            icon: Icon(
              Icons.add_circle_outline,
              color: DesignSystem.primaryColor,
              size: 20,
            ),
            label: Text(
              'Tambah',
              style: TextStyle(
                color: DesignSystem.primaryColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: EdgeInsets.all(DesignSystem.cardPadding),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari tugas atau mata kuliah...',
                hintStyle: TextStyle(color: DesignSystem.mutedColor),
                prefixIcon: Icon(Icons.search, color: DesignSystem.mutedColor),
                filled: true,
                fillColor: DesignSystem.surfaceColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    DesignSystem.borderRadius,
                  ),
                  borderSide: BorderSide(color: DesignSystem.borderColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    DesignSystem.borderRadius,
                  ),
                  borderSide: BorderSide(color: DesignSystem.borderColor),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    DesignSystem.borderRadius,
                  ),
                  borderSide: BorderSide(color: DesignSystem.primaryColor),
                ),
              ),
              onChanged: (value) => searchQuery.value = value,
            ),
          ),

          // Filter Chips
          Padding(
            padding: EdgeInsets.symmetric(horizontal: DesignSystem.cardPadding),
            child: Obx(
              () => SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    FilterChipWidget(
                      label: 'Semua',
                      isSelected: selectedFilter.value == 'Semua',
                      onTap: () => selectedFilter.value = 'Semua',
                    ),
                    SizedBox(width: 8),
                    FilterChipWidget(
                      label: 'Berjalan',
                      isSelected: selectedFilter.value == 'Berjalan',
                      onTap: () => selectedFilter.value = 'Berjalan',
                    ),
                    SizedBox(width: 8),
                    FilterChipWidget(
                      label: 'Selesai',
                      isSelected: selectedFilter.value == 'Selesai',
                      onTap: () => selectedFilter.value = 'Selesai',
                    ),
                    SizedBox(width: 8),
                    FilterChipWidget(
                      label: 'Terlambat',
                      isSelected: selectedFilter.value == 'Terlambat',
                      onTap: () => selectedFilter.value = 'Terlambat',
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(height: 16),

          // Task List
          Expanded(
            child: Obx(() {
              if (taskController.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }

              var filteredTasks = _getFilteredTasks();

              if (filteredTasks.isEmpty) {
                return Center(
                  child: Text('Tidak ada tugas', style: DesignSystem.bodyStyle),
                );
              }

              return RefreshIndicator(
                onRefresh: taskController.refreshTasks,
                child: ListView.builder(
                  padding: EdgeInsets.all(DesignSystem.cardPadding),
                  itemCount: filteredTasks.length,
                  itemBuilder: (context, index) {
                    final task = filteredTasks[index];
                    return TaskListItem(task: task);
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  List _getFilteredTasks() {
    List<TaskModel> tasks = taskController.allTasks;

    // Filter by status
    if (selectedFilter.value != 'Semua') {
      String status = selectedFilter.value.toUpperCase();
      tasks = tasks.where((t) => t.status == status).toList();
    }

    // Filter by search
    if (searchQuery.value.isNotEmpty) {
      tasks = tasks
          .where(
            (t) =>
                t.title.toLowerCase().contains(
                  searchQuery.value.toLowerCase(),
                ) ||
                (t.course?.toLowerCase().contains(
                      searchQuery.value.toLowerCase(),
                    ) ??
                    false),
          )
          .toList();
    }

    return tasks;
  }
}
