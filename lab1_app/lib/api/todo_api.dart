import 'dart:math';
import 'package:dio/dio.dart';
import '../models/todo.dart'; 
final _dio = Dio(BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'));

Future<T> withRetry<T>(Future<T> Function() op) async {
  for (var i = 0; ; i++) {
    try {
      return await op();
    } catch (_) {
      if (i == 4) {
        print("Try ${i + 1} failed. Giving up...");
        rethrow;
      }
      
      final b = (400 * (1 << i)).toInt();  
      final delayMilliseconds = b + Random().nextInt(b);
      
      print("Try no ${i + 1} failed. Wainting ${delayMilliseconds}ms...");

      await Future.delayed(Duration(milliseconds: delayMilliseconds));
    }
  }

throw Exception("Unexpected error");
}

Future<List<Todo>> fetchTodos() async {
  return withRetry(() async {
    

   final res = await _dio.get('/todos');

   //final res = await _dio.get('/nope');
   
    final raw = res.data as List<dynamic>;
    
    return raw
        .map((j) => Todo.fromJson(j as Map<String, dynamic>))
        .toList();
  });
}

/*
void main() async {
  print("Starting download...");
  try {
    final todos = await fetchTodos();
    print("Sucessfully downloaded ${todos.length} tasks.");
    print("First todo: ${todos.first.title}");
  } catch (e) {
    print("Fial. Couldnt download the data.");
  }
}
*/