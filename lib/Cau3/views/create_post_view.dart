import 'package:flutter/material.dart';
import '../controllers/post_controller.dart';

class CreatePostView extends StatefulWidget {
  @override
  _CreatePostViewState createState() => _CreatePostViewState();
}

class _CreatePostViewState extends State<CreatePostView> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();
  final PostController _controller = PostController();

  void _submitPost() async {
    try {
      await _controller.createPost(_titleController.text, _bodyController.text);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Post created successfully')));
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error creating post')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Create Post')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: _titleController, decoration: InputDecoration(labelText: 'Title')),
            TextField(controller: _bodyController, decoration: InputDecoration(labelText: 'Body')),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitPost,
              child: Text('Create Post'),
            )
          ],
        ),
      ),
    );
  }
}