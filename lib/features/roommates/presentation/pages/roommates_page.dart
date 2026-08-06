import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../widgets/roommate_card.dart';
import '../../domain/entities/roommate_entity.dart';
import '../providers/roommate_provider.dart';

class RoommatesPage extends StatefulWidget {
  const RoommatesPage({super.key});

  @override
  State<RoommatesPage> createState() => _RoommatesPageState();
}

class _RoommatesPageState extends State<RoommatesPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RoommateProvider>().fetchRoommates();
    });
  }

  Future<void> _showAddDialog() async {
    final nameController = TextEditingController();
    final emailController = TextEditingController();

    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Nuevo roomie'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Nombre'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Agregar')),
        ],
      ),
    );

    if (result != true || !mounted) return;

    if (nameController.text.trim().isEmpty || emailController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nombre y email son obligatorios.')),
      );
      return;
    }

    final roommate = RoommateEntity(
      id: '',
      name: nameController.text.trim(),
      email: emailController.text.trim(),
    );

    final ok = await context.read<RoommateProvider>().addRoommate(roommate);

    if (!mounted) return;
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo agregar al roomie.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RoommateProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Roomies', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        onPressed: _showAddDialog,
        child: const Icon(Icons.person_add_alt_1),
      ),
      body: RefreshIndicator(
        onRefresh: () => provider.fetchRoommates(),
        child: _buildBody(provider),
      ),
    );
  }

  Widget _buildBody(RoommateProvider provider) {
    if (provider.isLoading && provider.roommates.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.error != null && provider.roommates.isEmpty) {
      return ListView(
        children: [
          const SizedBox(height: 120),
          Center(
            child: Text(provider.error!, style: TextStyle(color: Colors.grey[600])),
          ),
          const SizedBox(height: 12),
          Center(
            child: TextButton(onPressed: provider.fetchRoommates, child: const Text('Reintentar')),
          ),
        ],
      );
    }

    if (provider.roommates.isEmpty) {
      return ListView(
        children: [
          const SizedBox(height: 120),
          Icon(Icons.people_outline, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 12),
          const Center(child: Text('Sin roomies todavía', style: TextStyle(fontSize: 18))),
          const SizedBox(height: 4),
          Center(child: Text('Toca + para agregar uno', style: TextStyle(color: Colors.grey[500]))),
        ],
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: provider.roommates.length,
      itemBuilder: (context, index) {
        final roommate = provider.roommates[index];
        return RoommateCard(
          roommate: roommate,
          onDelete: () => context.read<RoommateProvider>().deleteRoommate(roommate.id),
        );
      },
    );
  }
}
