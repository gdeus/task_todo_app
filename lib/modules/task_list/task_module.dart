import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_todo_app/modules/task_list/domain/i_repositories/i_tasks_repository.dart';
import 'package:task_todo_app/modules/task_list/domain/usecases/load_tasks_usecase.dart';
import 'package:task_todo_app/modules/task_list/domain/usecases/save_task_usecase.dart';
import 'package:task_todo_app/modules/task_list/external/tasks_repository.dart';

final getIt = GetIt.instance;

/// Tasks Module Initialization Class
abstract class TasksModule {
  /// Initializes the Tasks Module dependencies
  static Future<void> init() async {
    final sharedPreferences = await SharedPreferences.getInstance();

    getIt.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

    getIt.registerLazySingleton<ITasksRepository>(
      () => TasksRepository(getIt()),
    );

    getIt.registerLazySingleton<ILoadTasksUsecase>(
      () => LoadTasksUsecase(getIt()),
    );

    getIt.registerLazySingleton<ISaveTaskUsecase>(
      () => SaveTaskUsecase(getIt()),
    );
  }
}
