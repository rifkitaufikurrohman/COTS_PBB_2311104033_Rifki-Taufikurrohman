class TaskModel {
  final int? id;
  final String title;
  final String? course;
  final String? deadline;
  final String status;
  final String? note;
  final bool isDone;
  final String? createdAt;
  final String? updatedAt;

  TaskModel({
    this.id,
    required this.title,
    this.course,
    this.deadline,
    required this.status,
    this.note,
    required this.isDone,
    this.createdAt,
    this.updatedAt,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'],
      title: json['title'],
      course: json['course'],
      deadline: json['deadline'],
      status: json['status'],
      note: json['note'],
      isDone: json['is_done'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return  {
      'title' : title,
      'course' : course,
      'deadline' : deadline,
      'status' : status,
      'note' : note,
      'is_done' : isDone,
    };
  }

  Map<String, dynamic> toUpdateJson({
    String? newNote,
    bool? newIsDone,
    String? newStatus,
  }) {
    Map<String, dynamic> data = {};
    if (newNote != null) {
      data['note'] = newNote;
    }
    if (newIsDone != null) {
      data['is_done'] = newIsDone;
    }
    if (newStatus != null) {
      data['status'] = newStatus;
    }
    return data;
  }
}
