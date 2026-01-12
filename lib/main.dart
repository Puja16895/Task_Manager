import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_task_manager_app/presentation/bloc/task_event.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'core/network/api_client.dart';
import 'core/network/network_info.dart';
import 'data/datasources/local_data_source.dart';
import 'data/datasources/remote_data_source.dart';
import 'data/repositories/task_repository_impl.dart';
import 'domain/usecases/get_tasks.dart';
import 'domain/usecases/add_task.dart';
import 'domain/usecases/update_task.dart';
import 'domain/usecases/delete_task.dart';
import 'presentation/bloc/task_bloc.dart';
import 'presentation/pages/login_page.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocalDataSource.init();
  await Hive.initFlutter();
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    final apiClient = ApiClient();
    final networkInfo = NetworkInfoImpl();
    final remote = RemoteDataSourceImpl(apiClient);
    final local = LocalDataSourceImpl();
    final repository = TaskRepositoryImpl(remote, local, networkInfo);


    return MultiBlocProvider(
        providers: [
        BlocProvider(
        create: (_) => TaskBloc(
      getTasks: GetTasks(repository),
      addTask: AddTask(repository),
      updateTask: UpdateTask(repository),
      deleteTask: DeleteTask(repository),
    )..add(LoadTasksEvent()),
        )
        ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginPage(),
      ),
    );
  }
}