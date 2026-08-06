import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/post_entity.dart';
import '../providers/post_provider.dart';

class PostDetailPage extends StatefulWidget {
  final PostEntity post;

  const PostDetailPage({super.key, required this.post});

  @override
  State<PostDetailPage> createState() => _PostDetailPageState();
}

class _PostDetailPageState extends State<PostDetailPage> {
  late final TextEditingController titleController;
  late final TextEditingController bodyController;
  bool _editing = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.post.title);
    bodyController = TextEditingController(text: widget.post.body);
  }

  @override
  void dispose() {
    titleController.dispose();
    bodyController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);

    final updated = widget.post.copyWith(
      title: titleController.text.trim(),
      body: bodyController.text.trim(),
    );

    final ok = await context.read<PostProvider>().updatePost(widget.post.id, updated);

    if (!mounted) return;
    setState(() {
      _saving = false;
      if (ok) _editing = false;
    });

    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo actualizar el post.')),
      );
    }
  }

  Future<void> _delete() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar post'),
        content: const Text('¿Eliminar este post? Esta acción no se puede deshacer.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Eliminar')),
        ],
      ),
    );

    if (confirm != true || !mounted) return;

    final ok = await context.read<PostProvider>().deletePost(widget.post.id);
    if (ok && mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: Text(
          _editing ? 'Editar post' : 'Post #${widget.post.id}',
          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(_editing ? Icons.close : Icons.edit_outlined, color: Colors.black),
            onPressed: () => setState(() => _editing = !_editing),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.red),
            onPressed: _delete,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: _editing ? _buildEditForm() : _buildReadOnly(),
      ),
    );
  }

  Widget _buildReadOnly() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(titleController.text, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text(bodyController.text, style: TextStyle(fontSize: 15, color: Colors.grey[700], height: 1.5)),
          const SizedBox(height: 20),
          Chip(label: Text('userId: ${widget.post.userId}')),
        ],
      ),
    );
  }

  Widget _buildEditForm() {
    return Column(
      children: [
        TextField(controller: titleController, decoration: const InputDecoration(labelText: 'Título')),
        const SizedBox(height: 16),
        TextField(
          controller: bodyController,
          maxLines: 6,
          decoration: const InputDecoration(labelText: 'Contenido', alignLabelWithHint: true),
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.deepPurple),
            onPressed: _saving ? null : _save,
            child: _saving
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  )
                : const Text('Guardar cambios'),
          ),
        ),
      ],
    );
  }
}
