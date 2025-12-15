import 'package:flutter/material.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';
import 'package:task_todo_app/core/theme/text_styles/app_default_text_styles.dart';
import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/bloc/tasks_bloc.dart';

class SelectedTaskActionsWidget extends StatelessWidget {
  final TasksBloc bloc;
  final Set<Task> selectedTasks;
  final void Function(bool? value)? unselectAll;
  final void Function() onRemoveTasks;

  const SelectedTaskActionsWidget({
    super.key,
    required this.selectedTasks,
    required this.bloc,
    required this.unselectAll,
    required this.onRemoveTasks,
  });

  @override
  Widget build(BuildContext context) {
    Future<bool?> showActionConfirmationDialog() async =>
        await showDialog<bool>(
          context: context,
          useSafeArea: true,
          animationStyle: AnimationStyle(),
          builder: (context) => Scaffold(
            body: Container(
              color: AppColors.secundaryColor,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Icon(
                        Icons.delete,
                        size: 60,
                        color: AppColors.primaryDarkColor,
                      ),
                      Icon(Icons.warning, color: Colors.redAccent, size: 32),
                    ],
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Deseja mesmo excluir a(s) tarefa(s) selecionada(s)?",
                    style: AppDefaultTextStyles.bodyMedium,
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context, false);
                        },
                        child: Text("CANCELAR"),
                      ),
                      SizedBox(width: 10),
                      FilledButton(
                        onPressed: () {
                          Navigator.pop(context, true);
                        },
                        child: Text("CONFIRMAR"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );

    return Container(
      decoration: BoxDecoration(color: AppColors.primaryDarkColor),
      padding: EdgeInsets.only(left: 5, right: 5),
      margin: EdgeInsets.only(bottom: 0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Checkbox(value: true, onChanged: unselectAll),
              Text(
                '${selectedTasks.length} tarefa(s) selecionada(s)',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryLightColor,
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                tooltip: "Marcar como concluída(s)",
                icon: Icon(Icons.check_circle),
                onPressed: () {
                  List<Task> modifiedTasks = [];

                  for (var element in selectedTasks) {
                    modifiedTasks.add(
                      element.copyWith(taskStatus: TaskStatus.done),
                    );
                  }

                  bloc.add(OnSetTasks(modifiedTasks));
                  selectedTasks.clear();
                },
              ),
              IconButton(
                tooltip: "Excluir",
                icon: Icon(Icons.delete),
                onPressed: () async {
                  final isConfirmed = await showActionConfirmationDialog();

                  if (isConfirmed == true) {
                    List<Task> tasksToRemove = [];
                    for (var element in selectedTasks) {
                      tasksToRemove.add(
                        element.copyWith(taskStatus: TaskStatus.removed),
                      );
                    }

                    bloc.add(OnMarkAsRemovedTasks(tasksToRemove));
                    await Future.delayed(Duration(milliseconds: 600));

                    bloc.add(OnRemoveTasks(selectedTasks.toList()));
                    selectedTasks.clear();
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
