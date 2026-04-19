import 'package:flutter/material.dart';
import '../controllers/search_controller.dart';

class SearchView extends StatefulWidget {
  @override
  _SearchViewState createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  final SearchDataController _controller = SearchDataController();
  List<dynamic> _results = [];
  bool _isLoading = false;

  void _onSearch(String query) async {
    setState(() => _isLoading = true);
    var results = await _controller.searchProducts(query);
    setState(() {
      _results = results;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Search Products')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              onSubmitted: _onSearch,
              decoration: InputDecoration(labelText: 'Search keyword...', border: OutlineInputBorder()),
            ),
          ),
          if (_isLoading) CircularProgressIndicator(),
          Expanded(
            child: ListView.builder(
              itemCount: _results.length,
              itemBuilder: (context, index) {
                return ListTile(title: Text(_results[index]['title']));
              },
            ),
          )
        ],
      ),
    );
  }
}