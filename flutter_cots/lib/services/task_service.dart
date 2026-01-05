import "dart:convert";
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/task_model.dart';

class TaskService {
  Future<List<TaskModel>> getAllTasks() async {
    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.baseUrl}/rest/v1/tasks?select=*'),
        headers: ApiConfig.headers,
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => TaskModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal mengambil semua tasks');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<List<TaskModel>> getRunningTasks() async {
    try {
      final response = await http.get(
        Uri.parse(
          '${ApiConfig.baseUrl}/rest/v1/tasks?select=&status=eq.BERJALAN',
        ),
        headers: ApiConfig.headers,
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => TaskModel.fromJson(json)).toList();
      } else {
        throw Exception("Gagal mengambil tasks berjalan");
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<List<TaskModel>> getCompletedTasks() async {
    try {
      final response = await http.get(
        Uri.parse(
          '${ApiConfig.baseUrl}/rest/v1/tasks?select=*&status=eq.SELESAI',
        ),
        headers: ApiConfig.headers,
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => TaskModel.fromJson(json)).toList();
      } else {
        throw Exception("Gagal mengambil task yang selesai");
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<List<TaskModel>> getLateTasks() async {
    try {
      final response = await http.get(
        Uri.parse(
          '${ApiConfig.baseUrl}/rest/v1/tasks?select=*&status=eq.TERLAMBAT',
        ),
        headers: ApiConfig.headers,
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => TaskModel.fromJson(json)).toList();
      } else {
        throw Exception('Gagal mengambil task yang terlambat');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<TaskModel> createTask(TaskModel task) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiConfig.baseUrl}/rest/v1/tasks'),
        headers: {...ApiConfig.headers, 'Prefer': 'return=representation'},
        body: json.encode(task.toJson()),
      );

      if (response.statusCode == 201) {
        List<dynamic> data = json.decode(response.body);
        return TaskModel.fromJson(data[0]);
      } else {
        throw Exception('Gagal membuat task : ${response.body}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<TaskModel> updateTaskNote(int id, String note) async {
    try {
      final response = await http.patch(
        Uri.parse('${ApiConfig.baseUrl}/rest/v1/tasks?id=eq.$id'),
        headers: {...ApiConfig.headers, 'Prefer': 'return=representation'},
        body: json.encode({'note': note}),
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return TaskModel.fromJson(data[0]);
      } else {
        throw Exception('Gagal update task: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<TaskModel> markTaskAsCompleted(int id) async {
    try {
      final response = await http.patch(
        Uri.parse('${ApiConfig.baseUrl}/rest/v1/tasks?id=eq.$id'),
        headers: {...ApiConfig.headers, 'Prefer': 'return=representation'},
        body: json.encode({'is_done': true, 'status': 'SELESAI'}),
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return TaskModel.fromJson(data[0]);
      } else {
        throw Exception('Gagal menandai tasks sudah selesai: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<TaskModel> markTaskAsRunning(int id) async {
    try {
      final response = await http.patch(
        Uri.parse('${ApiConfig.baseUrl}/rest/v1/tasks?id=eq.$id'),
        headers: {...ApiConfig.headers, 'Prefer': 'return=representation'},
        body: json.encode({'is_done': false, 'status': 'BERJALAN'}),
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return TaskModel.fromJson(data[0]);
      } else {
        throw Exception('Gagal menandai tasks sedang berjalan: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<TaskModel> updateTask(
    int id, {
    String? note,
    bool? isDone,
    String? status,
  }) async {
    try {
      Map<String, dynamic> updateData = {};
      if (note != null) updateData['note'] = note;
      if (isDone != null) updateData['is_done'] = isDone;
      if (status != null) updateData['status'] = status;

      final response = await http.patch(
        Uri.parse('${ApiConfig.baseUrl}/rest/v1/tasks?id=eq.$id'),
        headers: {...ApiConfig.headers, 'Prefer': 'return=representation'},
        body: json.encode(updateData),
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return TaskModel.fromJson(data[0]);
      } else {
        throw Exception('gagal mengupdate task: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
