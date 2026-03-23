import 'package:equatable/equatable.dart';
import 'package:task_app/task/task_model.dart';

abstract class TaskState extends Equatable {
  const TaskState();

  @override
  List<Object> get props => [];
}

/// Initialized
class LoadingTaskState extends TaskState {
  const LoadingTaskState();

  @override
  List<Object> get props => [];
}

/// Success
class SuccessTaskState extends TaskState {
  final List<TaskModel> tasks;
  const SuccessTaskState({required this.tasks});

  @override
  List<Object> get props => [tasks];
}


class ErrorTaskState extends TaskState {
  const ErrorTaskState(this.errorMessage);

  final String errorMessage;

  @override
  String toString() => 'ErrorTaskState';

  @override
  List<Object> get props => [errorMessage];
}
