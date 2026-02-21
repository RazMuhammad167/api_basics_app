import 'package:flutter/material.dart';
import '../../data/crud_service.dart';
import '../../domain/models/crud_post.dart';
import 'post_editor_screen.dart';

class CrudManagerScreen extends StatefulWidget {
  const CrudManagerScreen({super.key});

  @override
  State<CrudManagerScreen> createState() => _CrudManagerScreenState();
}

class _CrudManagerScreenState extends State<CrudManagerScreen> {
  final CrudApiService _apiService = CrudApiService();
  List<CrudPost> _posts = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    setState(() => _isLoading = true);
    final data = await _apiService.getPosts();
    setState(() {
      _posts = data;
      _isLoading = false;
    });
  }

  void _handleDelete(int id) async {
    final success = await _apiService.deletePost(id);
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Deleted successfully"), backgroundColor: Colors.red),
      );
      _fetchData();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 6.2: CRUD Manager")),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const PostEditorPage()),
          );
          if (result == true) _fetchData();
        },
        child: const Icon(Icons.add),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: _posts.length,
        itemBuilder: (context, index) {
          final post = _posts[index];
          return ListTile(
            title: Text(post.title),
            subtitle: Text(post.body, maxLines: 1),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: () async {
                    final res = await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => PostEditorPage(post: post)),
                    );
                    if (res == true) _fetchData();
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => post.id != null ? _handleDelete(post.id!) : null,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}