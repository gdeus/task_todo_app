import 'package:task_todo_app/core/common/app_exception.dart';
import 'package:task_todo_app/core/common/responses/i_response_result/i_response_result.dart';
import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/domain/i_repositories/i_tasks_repository.dart';

abstract class ILoadTasksUsecase {
  Future<IResponseResult<List<Task>>> call();
}

class LoadTasksUsecase implements ILoadTasksUsecase {
  final ITasksRepository _repository;

  LoadTasksUsecase(this._repository);

  @override
  Future<IResponseResult<List<Task>>> call() async {
    try {
      return Success(await _repository.loadTasks());
    } catch (e) {
      return Fail(AppException(id: e, method: call, namespace: this));
    }
  }
}
