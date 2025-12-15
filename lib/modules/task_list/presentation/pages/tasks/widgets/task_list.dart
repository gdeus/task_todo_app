import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';
import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/bloc/tasks_bloc.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/widgets/selected_task_actions_widget.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/widgets/task_item.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/widgets/task_segmented_widget.dart';

class TaskListWidget extends StatefulWidget {
  final TasksBloc bloc;
  final List<Task> taskList;

  const TaskListWidget({super.key, required this.taskList, required this.bloc});

  @override
  State<StatefulWidget> createState() => _TaskListWidgetState();
}

class _TaskListWidgetState extends State<TaskListWidget> {
  Set<Task> selectedTasks = {};

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ColoredBox(
          color: AppColors.primaryDarkColor,
          child: AnimatedCrossFade(
            firstChild: Container(
              alignment: Alignment.topLeft,
              height: 50,
              color: AppColors.primaryDarkColor,
              child: Row(
                children: [
                  Container(
                    margin: EdgeInsets.only(left: 15, right: 15),
                    decoration: BoxDecoration(
                      // color: AppColors.backgroundColor,
                    ),
                    width: 20,
                    height: 20,
                    child: Icon(
                      Icons.list_alt,
                      color: AppColors.primaryLightColor,
                    ),
                  ),
                  Text(
                    "Lista de Tarefas",
                    style: TextStyle(
                      color: AppColors.primaryLightColor,
                      fontSize: 23,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            secondChild: SelectedTaskActionsWidget(
              bloc: widget.bloc,
              selectedTasks: selectedTasks,
              onRemoveTasks: () {},
              unselectAll: (value) {
                if (value == null) return;
                if (value == false) {
                  setState(() {
                    selectedTasks.clear();
                  });
                }
              },
            ),
            crossFadeState: selectedTasks.isEmpty
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
            duration: 300.ms,
          ),
        ),

        TasksSegmentedWidget(bloc: widget.bloc),

        widget.taskList.isEmpty
            ? Center(child: Text("Sem tarefas"))
            : Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: ClampingScrollPhysics(),
                  itemBuilder: (context, index) => TaskItem(
                    task: widget.taskList[index],
                    isSelected: selectedTasks.contains(widget.taskList[index]),
                    onToggleSelection: (value) {
                      if (value == null) return;

                      if (!value) {
                        setState(() {
                          selectedTasks.remove(widget.taskList[index]);
                        });

                        return;
                      }

                      setState(() {
                        selectedTasks.add(widget.taskList[index]);
                      });
                    },
                  ).animate().moveX(delay: (200 * (index + 1)).ms, begin: -500),
                  itemCount: widget.taskList.length,
                ),
              ),
      ],
    );
  }
}
