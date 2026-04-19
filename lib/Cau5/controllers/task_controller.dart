import 'package:http/http.dart' as http;

class TaskController {
  Future<bool> deleteTask(int id) async {
    final response = await http.delete(Uri.parse('https://jsonplaceholder.typicode.com/todos/$id'));
    return response.statusCode == 200;
  }
}