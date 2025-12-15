part of 'tasks_repository.dart';

extension TaskAdapter on Task {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'title': title, 'taskStatus': taskStatus.value};
  }

  static Task fromMap(Map<String, dynamic> map) {
    return Task(
      map['title'] as String,
      taskStatus: TaskStatus.fromValue(map['taskStatus']),
    );
  }

  String toJson() => json.encode(toMap());

  static Task fromJson(String source) =>
      TaskAdapter.fromMap(json.decode(source) as Map<String, dynamic>);

  static List<Task> fromJsonList(List<String> list) =>
      list.map((e) => TaskAdapter.fromJson(e)).toList();

  static List<String> toJsonList(List<Task> list) =>
      list.map((e) => e.toJson()).toList();
}
