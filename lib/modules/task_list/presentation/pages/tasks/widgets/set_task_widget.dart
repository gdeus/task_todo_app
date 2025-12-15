import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_todo_app/core/helpers/validators/task_name_validator.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';
import 'package:task_todo_app/core/theme/text_styles/app_default_text_styles.dart';
import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/bloc/tasks_bloc.dart';

class SetTaskWidget extends StatefulWidget {
  final TasksBloc bloc;

  final Task? task;

  const SetTaskWidget({super.key, this.task, required this.bloc});

  @override
  State<StatefulWidget> createState() => _SetTaskWidgetState();
}

class _SetTaskWidgetState extends State<SetTaskWidget> {
  late TextEditingController _taskNameController;

  String? _errorMessage;

  @override
  void initState() {
    _taskNameController = TextEditingController.fromValue(
      TextEditingValue(text: widget.task?.title ?? ""),
    );
    super.initState();
  }

  void setErrorMessage(String message) {
    setState(() {
      _errorMessage = message;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      resizeToAvoidBottomInset: true,
      body: Container(
        alignment: Alignment.center,

        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Flexible(
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.primaryDarkColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  ),
                ),
                height: 30,
                child: Text(
                  'Nova tarefa',
                  style: AppDefaultTextStyles.labelMedium,
                ),
              ),
            ),

            Container(
              margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
              decoration: BoxDecoration(
                color: AppColors.backgroundColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Flexible(
                child: TextField(
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        width: 2,
                        color: AppColors.primaryMidLightColor,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(
                        width: 2,
                        color: AppColors.primaryLightColor,
                      ),
                    ),
                    hintText: 'Digite o nome da tarefa',
                    errorStyle: AppDefaultTextStyles.bodySmall.copyWith(
                      color: AppColors.errorColor,
                    ),
                    errorText: _errorMessage,
                    hintStyle: AppDefaultTextStyles.bodySmall.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppColors.primaryMidLightColor,
                    ),
                    border: InputBorder.none,
                  ),
                  controller: _taskNameController,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 15, top: 5),
                    child: TextButton(
                      child: Text(
                        'Cancelar',
                        style: AppDefaultTextStyles.bodyMedium,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ),
                Flexible(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 15),
                    child: BlocListener<TasksBloc, TasksBlocState>(
                      bloc: widget.bloc,
                      listenWhen: (previous, current) =>
                          current.lastActionStatus == LastActionStatus.failed ||
                          current.lastActionStatus == LastActionStatus.added,
                      listener: (context, state) {
                        Navigator.pop(context);
                      },
                      child: FilledButton(
                        child: Text(
                          'Salvar',
                          style: AppDefaultTextStyles.labelMedium,
                        ),
                        onPressed: () async {
                          final errorMessage = StringValidator.validateTaskName(
                            _taskNameController.text.trim(),
                          );

                          if (errorMessage != null) {
                            setErrorMessage(errorMessage);
                            return;
                          }

                          widget.bloc.add(
                            OnAddTasks([Task(_taskNameController.text.trim())]),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
