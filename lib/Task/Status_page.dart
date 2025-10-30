import 'package:flutter/material.dart';
import 'package:scaleuptask/task_model.dart';

class StatusPage extends StatelessWidget {
  final List<Task> tasks;

  const StatusPage({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    final pending = tasks.where((t) => t.status == 'Pending').toList();
    final inProgress = tasks.where((t) => t.status == 'In Progress').toList();
    final completed = tasks.where((t) => t.status == 'Completed').toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      appBar: AppBar(
        title: const Text('Task Status'),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSection('⏳ Pending Tasks', pending, Colors.orangeAccent),
              const SizedBox(height: 20),
              _buildSection('🚧 In Progress', inProgress, Colors.blueAccent),
              const SizedBox(height: 20),
              _buildSection('✅ Completed', completed, Colors.green),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Task> list, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.25),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ExpansionTile(
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        iconColor: color,
        collapsedIconColor: color,
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: color,
          ),
        ),
        children: list.isEmpty
            ? [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'No tasks here.',
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ),
              ]
            : list
                  .map(
                    (task) => ListTile(
                      title: Text(
                        task.title,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(task.subtitle),
                      leading: Icon(Icons.circle, color: color, size: 12),
                    ),
                  )
                  .toList(),
      ),
    );
  }
}
