part of 'tasks_bloc.dart';

enum TaskListStatus { initial, loaded, failed }

enum LastActionStatus { added, removed, modified, none, failed }

enum TaskFilter { pending, done, all }

class TasksBlocState extends Equatable {
  final TaskListStatus listStatus;
  final LastActionStatus lastActionStatus;

  final List<Task> sourceTaskList;
  final List<Task> filteredTaskList;

  final TaskFilter taskFilter;

  final DateTime? updatedAt;

  const TasksBlocState(
    this.listStatus, {
    this.lastActionStatus = LastActionStatus.none,
    this.sourceTaskList = const [],
    this.filteredTaskList = const [],
    this.updatedAt,
    this.taskFilter = TaskFilter.all,
  });

  @override
  List<Object?> get props => [
    listStatus,
    lastActionStatus,
    sourceTaskList,
    filteredTaskList,
    updatedAt,
    taskFilter,
  ];

  TasksBlocState copyWith({
    TaskListStatus? listStatus,
    LastActionStatus? lastActionStatus,
    List<Task>? sourceTaskList,
    List<Task>? filteredTaskList,
    TaskFilter? taskFilter,
  }) {
    return TasksBlocState(
      listStatus ?? this.listStatus,
      lastActionStatus: lastActionStatus ?? this.lastActionStatus,
      sourceTaskList: sourceTaskList ?? this.sourceTaskList,
      filteredTaskList: filteredTaskList ?? this.filteredTaskList,
      taskFilter: taskFilter ?? this.taskFilter,
      updatedAt: DateTime.now(),
    );
  }
}
