import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_app/task/index.dart';

import 'package:drag_and_drop_lists/drag_and_drop_lists.dart';

class TaskScreen extends StatefulWidget {
  const TaskScreen({required TaskBloc taskBloc, super.key})
    : _taskBloc = taskBloc;

  final TaskBloc _taskBloc;

  @override
  TaskScreenState createState() {
    return TaskScreenState();
  }
}

class TaskScreenState extends State<TaskScreen> {
  TaskScreenState();

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskBloc, TaskState>(
      bloc: widget._taskBloc,
      builder: (BuildContext context, TaskState currentState) {
        if (currentState is LoadingTaskState) {
          return Center(child: CircularProgressIndicator());
        }
        if (currentState is ErrorTaskState) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(currentState.errorMessage),
                Padding(
                  padding: const EdgeInsets.only(top: 32.0),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    onPressed: _load,
                    child: Text('reload'),
                  ),
                ),
              ],
            ),
          );
        }
        if (currentState is SuccessTaskState) {
          final contents = currentState.tasks
              .map(
                (e) => DragAndDropItem(
                  child: ListTile(title: Text(e.name), subtitle: Text(e.name)),
                ),
              )
              .toList();

          return DragAndDropLists(
            children: [DragAndDropList(children: contents)],
            onItemReorder: _onItemReorder,
            onListReorder: (_, _) {},
            listPadding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 10,
            ),
            itemDivider: Divider(
              thickness: 2,
              height: 2,
              color: const Color.fromARGB(255, 243, 242, 248),
            ),
            itemDecorationWhileDragging: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withAlpha(1),
                  spreadRadius: 2,
                  blurRadius: 3,
                  offset: const Offset(0, 0), // changes position of shadow
                ),
              ],
            ),
            listInnerDecoration: BoxDecoration(
              color: Theme.of(context).canvasColor,
              borderRadius: const BorderRadius.all(Radius.circular(8.0)),
            ),
            lastItemTargetHeight: 8,
            addLastItemTargetHeightToTop: true,
            lastListTargetSize: 40,
            listDragHandle: const DragHandle(
              verticalAlignment: DragHandleVerticalAlignment.top,
              child: Padding(
                padding: EdgeInsets.only(right: 10),
                child: Icon(Icons.menu, color: Colors.transparent),
              ),
            ),
            itemDragHandle: const DragHandle(
              child: Padding(
                padding: EdgeInsets.only(right: 10),
                child: Icon(Icons.menu, color: Colors.blueGrey),
              ),
            ),
          );
        }
        return Center(child: CircularProgressIndicator());
      },
    );
  }

  void _load() {
    widget._taskBloc.add(LoadTaskEvent());
  }

  void _onItemReorder(
    int oldItemIndex,
    int oldListIndex,
    int newItemIndex,
    int newListIndex,
  ) {
    widget._taskBloc.add(
      ReorderTaskEvent(
        oldItemIndex: oldItemIndex,
        oldListIndex: oldListIndex,
        newItemIndex: newItemIndex,
        newListIndex: newListIndex,
      ),
    );
  }
}
