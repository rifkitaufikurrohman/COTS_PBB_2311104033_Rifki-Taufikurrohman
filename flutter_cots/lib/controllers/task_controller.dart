import 'package:get/get.dart';
import '../models/task_model.dart';
import '../services/task_service.dart';

class TaskController extends GetxController {
  final TaskService _taskService = TaskService();

  var allTasks = <TaskModel>[].obs;
  var runningTasks = <TaskModel>[].obs;
  var completedTasks = <TaskModel>[].obs;
  var lateTasks = <TaskModel>[].obs;

  var isLoading = false.obs;

  var errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAllTasks();
  }

  Future<void> fetchAllTasks() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      allTasks.value = await _taskService.getAllTasks();
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchRunningTasks() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      runningTasks.value = await _taskService.getRunningTasks();
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchCompletedTasks() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      completedTasks.value = await _taskService.getCompletedTasks();
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchLateTasks() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      lateTasks.value = await _taskService.getLateTasks();
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> addTask({
    required String title,
    String? course,
    String? deadline,
    required String status,
    String? note,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final newTask = TaskModel(
        title: title,
        course: course,
        deadline: deadline,
        status: status,
        note: note,
        isDone: false,
      );

      await _taskService.createTask(newTask);
      await fetchAllTasks();
      Get.snackbar('Success', 'Task berhasil ditambahkan');
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar('Error', 'Gagal menambahkan task');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateTaskNote(int id, String note) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await _taskService.updateTaskNote(id, note);
      await fetchAllTasks();
      Get.snackbar('Success', 'Catatan berhasil diupdate');
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar('Error', 'Gagal mengupdate catatan');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> markAsCompleted(int id) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await _taskService.markTaskAsCompleted(id);
      await fetchAllTasks();
      Get.snackbar('Success', 'Task ditandai selesai');
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar('Error', 'Gagal mengupdate task');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> markAsRunning(int id) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await _taskService.markTaskAsRunning(id);
      await fetchAllTasks();
      Get.snackbar('Success', 'Task kembali berjalan');
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar('Error', 'Gagal mengupdate task');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateTask(
    int id, {
    String? note,
    bool? isDone,
    String? status,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      await _taskService.updateTask(
        id,
        note: note,
        isDone: isDone,
        status: status,
      );
      await fetchAllTasks();
      Get.snackbar('Success', 'Task berhasil diupdate');
    } catch (e) {
      errorMessage.value = e.toString();
      Get.snackbar('Error', 'Gagal mengupdate task');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshTasks() async {
    await fetchAllTasks();
  }
}
