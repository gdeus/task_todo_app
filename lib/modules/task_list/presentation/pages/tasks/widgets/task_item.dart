import 'package:flutter/material.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';
import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';

class TaskItem extends StatelessWidget {
  final Task task;
  final bool isSelected;
  final void Function(bool? value) onToggleSelection;

  const TaskItem({
    super.key,
    required this.task,
    required this.onToggleSelection,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          curve: Curves.fastOutSlowIn,
          width: task.taskStatus.isRemoved
              ? MediaQuery.widthOf(context) - 100
              : isSelected
              ? 10
              : 0,
        ),
        Flexible(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(1),
                topRight: Radius.circular(5),
                bottomLeft: Radius.circular(5),
                bottomRight: Radius.circular(1),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Checkbox(
                      value: isSelected,
                      onChanged: (value) {
                        onToggleSelection(value);
                      },
                    ),
                    Flexible(
                      child: Text(
                        task.title,
                        softWrap: true,
                        maxLines: 1,
                        style: TextStyle(
                          color: AppColors.primaryDarkColor,
                          fontWeight: FontWeight.w500,
                          decoration: !task.taskStatus.isDone
                              ? TextDecoration.none
                              : TextDecoration.lineThrough,
                          decorationThickness: 2,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    SizedBox(width: 50),
                    Expanded(
                      child: Divider(
                        color: AppColors.primaryLightColor,
                        thickness: 1,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
