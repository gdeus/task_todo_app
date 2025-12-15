import 'package:equatable/equatable.dart';
import 'package:task_todo_app/core/common/app_exception.dart';
import 'package:task_todo_app/core/logs/app_logger.dart' show AppLogger;

part '../failure_result.dart';
part '../success_result.dart';

abstract class IResponseResult<DataType extends Object> extends Equatable {
  void resolve({
    required void Function(AppException error) onFail,
    required void Function(DataType data) onSuccess,
  }) {
    if (this is Success) {
      AppLogger.log(
        codeId: 'Success',
        method: 'resolve',
        namespace: runtimeType,
        serviceName: 'IResponseResult',
        details: (this as Success<DataType>).data,
      );
      return onSuccess((this as Success<DataType>).data);
    }

    if (this is Fail) {
      return onFail((this as Fail).error);
    }
  }
}
