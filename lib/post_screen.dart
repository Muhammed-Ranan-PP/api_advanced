import 'package:flutter/material.dart';
import 'post_model.dart';
import 'api_service.dart';
class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  List<PostModel>posts = [];
  bool isLoading = true;
  @override
  void initState() {
    
    super.initState();
    fetchData();
  }
  Future<void>fetchData()async{
    posts = await fetchPosts();
    setState(() {
      isLoading = false;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Api_Bloc"
        ),
      ),
    );
  }
}
