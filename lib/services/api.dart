import 'package:dio/dio.dart';
import 'package:mobile_app/models/task.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://192.168.1.66:8000/',
      headers: {'Content-Type': 'application/json'},
    ),
  );

  //get Tasks : READ

  Future<List<TaskModel>> getTask() async {
    try {
      final response = await _dio.get('todo/tasks');
      return (response.data as List)
          .map((task) => TaskModel.fromJson(task))
          .toList();
    } catch (e) {
      return [];
    }
  }

  //Add a new Task : CREATE
  Future<void> addTask(TaskModel task) async {
    try {
      await _dio.post('todo/tasks/', data: task.toJson());
    } catch (e) {
      //error;
      print(">>>>> Error: $e");
    }
  }

  // update a task : UPDATE

  Future<void> updateTask(TaskModel task) async {
    try {
      await _dio.put('todo/tasks/${task.id}/', data: task.toJson());
    } catch (e) {
      // Error ;
      print(">>>>> Error: $e");
    }
  }

  // Delete a Task : DELETE

  Future<void> deleteTask(TaskModel task) async {
    try {
      await _dio.delete('todo/tasks/${task.id}/');
    } catch (e) {
      // Error ;
      print(">>>>> Error: $e");
    }
  }
}
