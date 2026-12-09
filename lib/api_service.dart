import 'package:http/http.dart' as http;

import 'dart:convert';

import 'package:api_new/post_model.dart';

Future<List<PostModel>> fetchPosts() async {
  final response = await http.get(
    Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    
  );
  if(response.statusCode == 200){
  final List<dynamic>data = jsonDecode(response.body);
  return data.map((json)=>PostModel.fromJson(json)).toList();
  }else{
    throw Exception("Failed to load Posts");
  }
  
}
