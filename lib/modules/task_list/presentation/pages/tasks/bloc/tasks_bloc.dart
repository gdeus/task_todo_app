// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/domain/usecases/load_tasks_usecase.dart';
import 'package:task_todo_app/modules/task_list/domain/usecases/save_task_usecase.dart';

part 'tasks_bloc_state_part.dart';
part 'tasks_bloc_events_part.dart';

class TasksBloc extends Bloc<TasksBlocEvent, TasksBlocState> {
  TasksBloc({
    required ILoadTasksUsecase loadTasksUsecase,
    required ISaveTaskUsecase saveTaskUsecase,
  }) : super(TasksBlocState(TaskListStatus.initial)) {
    on<OnLoadTasks>((event, emit) async {
      final res = await loadTasksUsecase();

      res.resolve(
        onFail: (err) => emit(TasksBlocState(TaskListStatus.failed)),
        onSuccess: (data) => emit(
          TasksBlocState(
            TaskListStatus.loaded,
            sourceTaskList: data,
            filteredTaskList: data,
            taskFilter: TaskFilter.all,
          ),
        ),
      );
    });

    on<OnAddTasks>((event, emit) async {
      final updatedList = Set.of(state.sourceTaskList)..addAll(event.tasks);

      final res = await saveTaskUsecase(updatedList.toList());

      res.resolve(
        onFail: (err) =>
            emit(state.copyWith(lastActionStatus: LastActionStatus.failed)),
        onSuccess: (data) => emit(
          state.copyWith(
            lastActionStatus: LastActionStatus.added,
            sourceTaskList: updatedList.toList(),
            filteredTaskList: _filterList(
              state.taskFilter,
              updatedList.toList(),
            ),
          ),
        ),
      );
    });

    on<OnSetTasks>((event, emit) async {
      final updatedList = state.sourceTaskList
          .where((e) => !event.modifiedTasks.contains(e))
          .toList();

      updatedList.addAll(event.modifiedTasks);

      final finalList = updatedList.toList();

      final res = await saveTaskUsecase(finalList);

      res.resolve(
        onFail: (err) =>
            emit(state.copyWith(lastActionStatus: LastActionStatus.failed)),
        onSuccess: (data) => emit(
          state.copyWith(
            lastActionStatus: LastActionStatus.modified,
            sourceTaskList: finalList,
            filteredTaskList: _filterList(state.taskFilter, finalList),
          ),
        ),
      );
    });

    on<OnMarkAsRemovedTasks>((event, emit) async {
      final updatedList = state.sourceTaskList
          .where((e) => !event.tasksToRemove.contains(e))
          .toList();

      updatedList.addAll(event.tasksToRemove);

      final finalList = updatedList.toList();

      emit(
        state.copyWith(
          sourceTaskList: finalList,
          filteredTaskList: _filterList(state.taskFilter, finalList),
        ),
      );
    });

    on<OnRemoveTasks>((event, emit) async {
      final updatedList = state.sourceTaskList
          .where((e) => !event.tasksToRemove.contains(e))
          .toList();

      final res = await saveTaskUsecase(updatedList);

      res.resolve(
        onFail: (err) =>
            emit(state.copyWith(lastActionStatus: LastActionStatus.failed)),
        onSuccess: (data) => emit(
          state.copyWith(
            lastActionStatus: LastActionStatus.removed,
            sourceTaskList: updatedList,
            filteredTaskList: _filterList(state.taskFilter, updatedList),
          ),
        ),
      );
    });

    on<OnFilterTasks>((event, emit) async {
      emit(
        state.copyWith(
          taskFilter: event.filter,
          filteredTaskList: _filterList(event.filter, state.sourceTaskList),
        ),
      );
    });
  }

  List<Task> _filterList(TaskFilter filter, List<Task> sourceList) {
    List<Task> filteredList = [];

    switch (filter) {
      case TaskFilter.pending:
        filteredList = sourceList.where((e) => e.taskStatus.isPending).toList();
        break;
      case TaskFilter.done:
        filteredList = sourceList.where((e) => e.taskStatus.isDone).toList();
        break;
      case TaskFilter.all:
        filteredList = sourceList;
    }
    return filteredList;
  }
}
