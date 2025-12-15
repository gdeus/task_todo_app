import 'package:task_todo_app/core/common/app_exception.dart';
import 'package:task_todo_app/core/common/responses/i_response_result/i_response_result.dart';
import 'package:task_todo_app/modules/task_list/domain/entities/task.dart';
import 'package:task_todo_app/modules/task_list/domain/i_repositories/i_tasks_repository.dart';

abstract class ISaveTaskUsecase {
  Future<IResponseResult<bool>> call(List<Task> tasks);
}

class SaveTaskUsecase implements ISaveTaskUsecase {
  final ITasksRepository _repository;

  SaveTaskUsecase(this._repository);

  @override
  Future<IResponseResult<bool>> call(List<Task> tasks) async {
    try {
      return Success(await _repository.saveTasks(tasks));
    } catch (e) {
      return Fail(AppException(id: e, method: call, namespace: this));
    }
  }
}
