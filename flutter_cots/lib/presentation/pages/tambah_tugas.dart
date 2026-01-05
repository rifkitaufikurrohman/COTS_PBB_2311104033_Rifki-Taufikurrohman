import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/task_controller.dart';
import '../../design_system/design_system.dart';

class TambahTugas extends StatelessWidget {
  final TaskController taskController = Get.find();
  final judulController = TextEditingController();
  final deadlineController = TextEditingController();
  final catatanController = TextEditingController();
  final RxString selectedMataKuliah = ''.obs;
  final RxString judulError = ''.obs;
  final RxBool isCompleted = false.obs;

  TambahTugas({super.key});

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
          'Tambah Tugas',
          style: DesignSystem.titleStyle.copyWith(
            color: DesignSystem.textColor,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(DesignSystem.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul Tugas
            Text(
              'Judul Tugas',
              style: DesignSystem.sectionStyle.copyWith(fontSize: 16),
            ),
            SizedBox(height: 8),
            Obx(
              () => TextField(
                controller: judulController,
                decoration: InputDecoration(
                  hintText: 'Masukkan judul tugas',
                  hintStyle: TextStyle(color: DesignSystem.mutedColor),
                  filled: true,
                  fillColor: DesignSystem.surfaceColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      DesignSystem.borderRadius,
                    ),
                    borderSide: BorderSide(
                      color: judulError.value.isNotEmpty
                          ? DesignSystem.dangerColor
                          : DesignSystem.borderColor,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      DesignSystem.borderRadius,
                    ),
                    borderSide: BorderSide(
                      color: judulError.value.isNotEmpty
                          ? DesignSystem.dangerColor
                          : DesignSystem.borderColor,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      DesignSystem.borderRadius,
                    ),
                    borderSide: BorderSide(
                      color: judulError.value.isNotEmpty
                          ? DesignSystem.dangerColor
                          : DesignSystem.primaryColor,
                    ),
                  ),
                ),
                onChanged: (value) {
                  if (value.isNotEmpty) judulError.value = '';
                },
              ),
            ),
            Obx(
              () => judulError.value.isNotEmpty
                  ? Padding(
                      padding: EdgeInsets.only(top: 8, left: 4),
                      child: Text(
                        judulError.value,
                        style: TextStyle(
                          color: DesignSystem.dangerColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  : SizedBox.shrink(),
            ),

            SizedBox(height: 24),

            // Mata Kuliah
            Text(
              'Mata Kuliah',
              style: DesignSystem.sectionStyle.copyWith(fontSize: 16),
            ),
            SizedBox(height: 8),
            Obx(
              () => DropdownButtonFormField<String>(
                value: selectedMataKuliah.value.isEmpty
                    ? null
                    : selectedMataKuliah.value,
                decoration: InputDecoration(
                  hintText: 'Pilih mata kuliah',
                  hintStyle: TextStyle(color: DesignSystem.mutedColor),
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
                items:
                    [
                      'Pemrograman Lanjut',
                      'Rekayasa Perangkat Lunak',
                      'UI Engineering',
                      'Supply Chain',
                      'Metodologi Penelitian',
                      'KKN Tematik',
                    ].map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                onChanged: (value) => selectedMataKuliah.value = value ?? '',
              ),
            ),

            SizedBox(height: 24),

            // Deadline
            Text(
              'Deadline',
              style: DesignSystem.sectionStyle.copyWith(fontSize: 16),
            ),
            SizedBox(height: 8),
            TextField(
              controller: deadlineController,
              readOnly: true,
              decoration: InputDecoration(
                hintText: 'Pilih tanggal',
                hintStyle: TextStyle(color: DesignSystem.mutedColor),
                filled: true,
                fillColor: DesignSystem.surfaceColor,
                suffixIcon: Icon(
                  Icons.calendar_today,
                  color: DesignSystem.mutedColor,
                ),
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
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2030),
                );
                if (date != null) {
                  deadlineController.text =
                      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
                }
              },
            ),

            SizedBox(height: 24),

            // Checkbox Tugas Selesai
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
                      },
                      activeColor: DesignSystem.primaryColor,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Tugas sudah selesai',
                        style: DesignSystem.bodyStyle.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24),

            // Catatan
            Text(
              'Catatan',
              style: DesignSystem.sectionStyle.copyWith(fontSize: 16),
            ),
            SizedBox(height: 8),
            TextField(
              controller: catatanController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: 'Catatan tambahan (optional)',
                hintStyle: TextStyle(color: DesignSystem.mutedColor),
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
            ),

            SizedBox(height: 32),

            // Action Buttons
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Get.back(),
                    style: OutlinedButton.styleFrom(
                      minimumSize: Size(
                        double.infinity,
                        DesignSystem.buttonHeight,
                      ),
                      side: BorderSide(color: DesignSystem.borderColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          DesignSystem.borderRadius,
                        ),
                      ),
                    ),
                    child: Text(
                      'Batal',
                      style: TextStyle(
                        color: DesignSystem.textColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _handleSubmit,
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(
                        double.infinity,
                        DesignSystem.buttonHeight,
                      ),
                      backgroundColor: DesignSystem.primaryColor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          DesignSystem.borderRadius,
                        ),
                      ),
                    ),
                    child: Text('Simpan', style: DesignSystem.buttonStyle),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _handleSubmit() {
    // Validation
    if (judulController.text.isEmpty) {
      judulError.value = 'Judul tugas wajib diisi!';
      return;
    }

    // Determine status
    String status = isCompleted.value ? 'SELESAI' : 'BERJALAN';

    // Add task
    taskController.addTask(
      title: judulController.text,
      course: selectedMataKuliah.value.isEmpty
          ? null
          : selectedMataKuliah.value,
      deadline: deadlineController.text.isEmpty
          ? null
          : deadlineController.text,
      status: status,
      note: catatanController.text.isEmpty ? null : catatanController.text,
    );

    Get.back();
  }
}
