import 'package:flutter/material.dart';
import '../controllers/profile_controller.dart';

class UpdateUserView extends StatefulWidget {
  @override
  _UpdateUserViewState createState() => _UpdateUserViewState();
}

class _UpdateUserViewState extends State<UpdateUserView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final ProfileController _controller = ProfileController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() async {
    var data = await _controller.getUser();
    setState(() {
      _nameController.text = data['name'];
      _emailController.text = data['email'];
    });
  }

  void _updateData() async {
    if (_formKey.currentState!.validate()) {
      await _controller.updateUser(_nameController.text, _emailController.text);
      setState(() {});
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Update successful')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Update User')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(controller: _nameController, decoration: InputDecoration(labelText: 'Name')),
              TextFormField(controller: _emailController, decoration: InputDecoration(labelText: 'Email')),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _updateData,
                child: Text('Update Info'),
              )
            ],
          ),
        ),
      ),
    );
  }
}