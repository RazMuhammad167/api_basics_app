import 'package:flutter/material.dart';
import '../../domain/models/crud_post.dart';
import '../../data/crud_service.dart';

class PostEditorPage extends StatefulWidget {
  final CrudPost? post;
  const PostEditorPage({super.key, this.post});

  @override
  State<PostEditorPage> createState() => _PostEditorPageState();
}

class _PostEditorPageState extends State<PostEditorPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _tCtrl, _bCtrl;
  final _service = CrudApiService();
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _tCtrl = TextEditingController(text: widget.post?.title ?? '');
    _bCtrl = TextEditingController(text: widget.post?.body ?? '');
  }

  void _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    final data = CrudPost(
      id: widget.post?.id,
      title: _tCtrl.text.trim(),
      body: _bCtrl.text.trim(),
    );

    bool success = widget.post == null
        ? await _service.createPost(data)
        : await _service.updatePost(data);

    if (!mounted) return;

    setState(() => _isSaving = false);

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.post == null
              ? "Post Created Successfully"
              : "Post Updated Successfully"),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("API Error Occurred"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.post == null ? "ADD" : "EDIT")),
      body: _isSaving
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(controller: _tCtrl, decoration: const InputDecoration(labelText: "Title"), validator: (v) => v!.isEmpty ? "Required" : null),
              const SizedBox(height: 20),
              TextFormField(controller: _bCtrl, maxLines: 3, decoration: const InputDecoration(labelText: "Body"), validator: (v) => v!.isEmpty ? "Required" : null),
              const SizedBox(height: 30),
              SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(onPressed: _save, child: const Text("SAVE DATA"))
              )
            ],
          ),
        ),
      ),
    );
  }
}