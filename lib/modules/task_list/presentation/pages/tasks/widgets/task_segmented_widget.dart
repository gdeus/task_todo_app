import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/bloc/tasks_bloc.dart';

enum TaskStatus { all, pending, done }

class TasksSegmentedWidget extends StatelessWidget {
  final TasksBloc bloc;
  const TasksSegmentedWidget({super.key, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentGeometry.topCenter,
          end: AlignmentGeometry.bottomCenter,
          stops: [.5, .5],
          colors: [AppColors.primaryDarkColor, AppColors.secundaryColor],
        ),
      ),
      child: BlocBuilder<TasksBloc, TasksBlocState>(
        bloc: bloc,
        builder: (context, state) => SegmentedButton<TaskFilter>(
          segments: const <ButtonSegment<TaskFilter>>[
            ButtonSegment<TaskFilter>(
              value: TaskFilter.all,
              label: Text('Todos'),
            ),
            ButtonSegment<TaskFilter>(
              value: TaskFilter.pending,
              label: Text('Pendente'),
            ),
            ButtonSegment<TaskFilter>(
              value: TaskFilter.done,
              label: Text('Feito'),
            ),
          ],
          selected: <TaskFilter>{state.taskFilter},
          onSelectionChanged: (Set<TaskFilter> newSelection) {
            bloc.add(OnFilterTasks(filter: newSelection.first));
          },
        ),
      ),
    );
  }
}
