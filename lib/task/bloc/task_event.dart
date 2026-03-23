import 'dart:async';
import 'dart:developer' as developer;

import 'package:flutter/material.dart';

import '../index.dart';
import '../task_repository.dart';

@immutable
abstract class TaskEvent {
  Stream<TaskState> applyAsync({TaskState currentState, TaskBloc bloc});
  final TaskRepository _taskRepository = TaskRepository();
}

class LoadingTaskEvent extends TaskEvent {
  @override
  Stream<TaskState> applyAsync({
    TaskState? currentState,
    TaskBloc? bloc,
  }) async* {
    yield LoadingTaskState();
  }
}

class LoadTaskEvent extends TaskEvent {
  @override
  String toString() => 'LoadTaskEvent';

  LoadTaskEvent();

  @override
  Stream<TaskState> applyAsync({
    TaskState? currentState,
    TaskBloc? bloc,
  }) async* {
    try {
      yield LoadingTaskState();
      await Future.delayed(const Duration(seconds: 1));
      yield SuccessTaskState(tasks: _taskRepository.getTasks());
    } catch (version, stackTrace) {
      developer.log(
        '$version',
        name: 'LoadTaskEvent',
        error: version,
        stackTrace: stackTrace,
      );
      yield ErrorTaskState(stackTrace.toString());
    }
  }
}

class ReorderTaskEvent extends TaskEvent {
  @override
  String toString() => 'ReorderTaskEvent';

  ReorderTaskEvent({
    required this.oldItemIndex,
    required this.oldListIndex,
    required this.newItemIndex,
    required this.newListIndex,
  });

  final int oldItemIndex;
  final int oldListIndex;
  final int newItemIndex;
  final int newListIndex;

  @override
  Stream<TaskState> applyAsync({
    TaskState? currentState,
    TaskBloc? bloc,
  }) async* {
    try {
      yield LoadingTaskState();
      yield SuccessTaskState(
        tasks: _taskRepository.getReorderedTasks(
          oldItemIndex: oldItemIndex,
          oldListIndex: oldListIndex,
          newItemIndex: newItemIndex,
          newListIndex: newListIndex,
        ),
      );
    } catch (version, stackTrace) {
      developer.log(
        '$version',
        name: 'ReorderTaskEvent',
        error: version,
        stackTrace: stackTrace,
      );
      yield ErrorTaskState(stackTrace.toString());
    }
  }
}
