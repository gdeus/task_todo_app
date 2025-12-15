part of 'tasks_bloc.dart';

abstract class TasksBlocEvent extends Equatable {}

class OnAddTasks extends TasksBlocEvent {
  final List<Task> tasks;

  OnAddTasks(this.tasks);

  @override
  List<Object?> get props => [tasks];
}

class OnSetTasks extends TasksBlocEvent {
  final List<Task> modifiedTasks;

  OnSetTasks(this.modifiedTasks);

  @override
  List<Object?> get props => [modifiedTasks];
}

class OnMarkAsRemovedTasks extends TasksBlocEvent {
  final List<Task> tasksToRemove;

  OnMarkAsRemovedTasks(this.tasksToRemove);

  @override
  List<Object?> get props => [tasksToRemove];
}

class OnRemoveTasks extends TasksBlocEvent {
  final List<Task> tasksToRemove;

  OnRemoveTasks(this.tasksToRemove);

  @override
  List<Object?> get props => [tasksToRemove];
}

class OnLoadTasks extends TasksBlocEvent {
  @override
  List<Object?> get props => [];
}

class OnFilterTasks extends TasksBlocEvent {
  final TaskFilter filter;

  OnFilterTasks({required this.filter});
  @override
  List<Object?> get props => [filter];
}
