import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:task_todo_app/core/theme/colors/app_colors.dart';
import 'package:task_todo_app/core/widgets/snackbar/app_snackbars.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/bloc/tasks_bloc.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/widgets/set_task_widget.dart';
import 'package:task_todo_app/modules/task_list/presentation/pages/tasks/widgets/task_list.dart';

class TasksPage extends StatefulWidget {
  const TasksPage({super.key});

  @override
  State<StatefulWidget> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final bloc = TasksBloc(
    saveTaskUsecase: GetIt.instance(),
    loadTasksUsecase: GetIt.instance(),
  );

  final TextEditingController _editingController = TextEditingController();

  @override
  void initState() {
    bloc.add(OnLoadTasks());
    super.initState();
  }

  @override
  void dispose() {
    bloc.close();
    _editingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(toolbarHeight: 30),
      body: BlocConsumer<TasksBloc, TasksBlocState>(
        listenWhen: (previous, current) =>
            previous.lastActionStatus != current.lastActionStatus,
        listener: (context, state) {
          switch (state.lastActionStatus) {
            case LastActionStatus.added:
              AppSnackbars.showSuccessSnackbar(
                context,
                "Tarefa adicionada com sucesso!",
              );
            case LastActionStatus.modified:
              AppSnackbars.showSuccessSnackbar(
                context,
                "Tarefa(s) alterada(s) com sucesso!",
              );
            case LastActionStatus.removed:
              AppSnackbars.showSuccessSnackbar(
                context,
                "Tarefa(s) removida(s) com sucesso!",
              );
            case LastActionStatus.none:
              break;
            case LastActionStatus.failed:
              AppSnackbars.showErrorSnackbar(
                context,
                "Não foi possível salvar a(s) tarefa(s).",
              );
          }
        },
        bloc: bloc,
        builder: (context, state) => switch (state.listStatus) {
          TaskListStatus.initial => Center(child: Text("Carregando...")),

          TaskListStatus.loaded => TaskListWidget(
            taskList: state.filteredTaskList,
            bloc: bloc,
          ),
          TaskListStatus.failed => Center(
            child: Text("Falha ao carregar tarefas"),
          ),
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton.extended(
        label: Text("Nova tarefa"),
        isExtended: true,
        icon: Icon(Icons.add),

        backgroundColor: AppColors.primaryMidDarkColor,
        onPressed: () {
          showModalBottomSheet<void>(
            context: context,
            useSafeArea: true,
            isDismissible: false,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.only(
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25),
              ),
            ),

            sheetAnimationStyle: AnimationStyle(
              duration: Duration(milliseconds: 500),
              curve: Curves.linear,
            ),
            builder: (BuildContext context) {
              return SetTaskWidget(bloc: bloc);
            },
          );
        },
      ),
    );
  }
}
