import 'package:equatable/equatable.dart';

enum TaskStatus {
  pending("pending"),
  removed("removed"),
  done("done");

  final String value;

  const TaskStatus(this.value);

  factory TaskStatus.fromValue(String value) =>
      TaskStatus.values.firstWhere((e) => e.value == value);

  bool get isPending => this == TaskStatus.pending;
  bool get isDone => this == TaskStatus.done;
  bool get isRemoved => this == TaskStatus.removed;
}

class Task extends Equatable {
  final String title;
  final TaskStatus taskStatus;

  const Task(this.title, {this.taskStatus = TaskStatus.pending});

  @override
  List<Object> get props => [title];

  Task copyWith({String? title, TaskStatus? taskStatus}) {
    return Task(title ?? this.title, taskStatus: taskStatus ?? this.taskStatus);
  }
}
