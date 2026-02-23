import 'package:education/features/tasks/presentation/bloc/tasks/tasks_bloc.dart';
import 'package:education/features/tasks/presentation/bloc/tasks/tasks_event.dart';
import 'package:education/features/tasks/presentation/bloc/tasks/tasks_state.dart';
import 'package:education/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UsersPage extends StatefulWidget {
  const UsersPage({super.key});

  @override
  State<UsersPage> createState() => _UsersPageState();
}

class _UsersPageState extends State<UsersPage> {
  void refresh(BuildContext context) {
    context.read<TasksBloc>().add(GetTasksListEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<TasksBloc>(),
      child: Scaffold(
        appBar: AppBar(title: Text("Tasks")),
        body: Builder(
          builder: (context) {
            return RefreshIndicator.adaptive(
              onRefresh: () async => refresh(context),
              child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: BlocBuilder<TasksBloc, TasksState>(
                  builder: (context, state) {
                    if (state is TasksLoading) {
                      return Center(child: CircularProgressIndicator());
                    }
                    if (state is TasksFailed) {
                      return Column(
                        children: [
                          Text(state.exception.toString()),
                          IconButton(onPressed: () => refresh(context), icon: Icon(Icons.refresh)),
                        ],
                      );
                    }
                    if (state is TasksListSuccess) {
                      return ConstrainedBox(
                        constraints: BoxConstraints(minHeight: 100),
                        child: Column(
                          children: state.tasks
                              .map((task) => Container(child: Column(children: [Text(task.title), Text(task.description ?? "")])))
                              .toList(),
                        ),
                      );
                    }
                    return IconButton(onPressed: () => refresh(context), icon: Icon(Icons.refresh));
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
