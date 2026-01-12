import 'dart:convert';
import 'package:http/http.dart' as http;


class ApiClient {
  static const baseUrl = 'https://jsonplaceholder.typicode.com';


  Future<List<dynamic>> getTodos() async {
    final res = await http.get(Uri.parse('$baseUrl/todos'));
    return jsonDecode(res.body);
  }


  Future<void> addTodo(String title) async {
    await http.post(Uri.parse('$baseUrl/todos'),
        body: jsonEncode({'title': title, 'completed': false}),
        headers: {'Content-Type': 'application/json'});
  }


  Future<void> updateTodo(int id, bool completed) async {
    await http.patch(Uri.parse('$baseUrl/todos/$id'),
        body: jsonEncode({'completed': completed}),
        headers: {'Content-Type': 'application/json'});
  }


  Future<void> deleteTodo(int id) async {
    await http.delete(Uri.parse('$baseUrl/todos/$id'));
  }
}