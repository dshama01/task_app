import 'dart:async';
import 'dart:developer' as developer;

import 'package:bloc/bloc.dart';

import '../index.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  // todo: check singleton for logic in project
  // use GetIt for DI in projct
  static final TaskBloc _taskBlocSingleton = TaskBloc._internal();
  factory TaskBloc() {
    return _taskBlocSingleton;
  }

  TaskBloc._internal() : super(LoadingTaskState()) {
    on<TaskEvent>((event, emit) {
      return emit.forEach<TaskState>(
        event.applyAsync(currentState: state, bloc: this),
        onData: (state) => state,
        onError: (error, stackTrace) {
          developer.log(
            '$error',
            name: 'TaskBloc',
            error: error,
            stackTrace: stackTrace,
          );
          return ErrorTaskState(stackTrace.toString());
        },
      );
    });
  }

  @override
  Future<void> close() async {
    // dispose objects
    await super.close();
  }

  TaskState get initialState => LoadingTaskState();
}
