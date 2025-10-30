import 'package:flutter/material.dart';
import 'package:scaleuptask/task_model.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const TaskCard({
    super.key,
    required this.task,
    required this.onEdit,
    required this.onDelete,
  });

  Color get statusColor {
    switch (task.status) {
      case 'Completed':
        return Colors.green;
      case 'In Progress':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 3, vertical: 3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 0,
            vertical: 0,
          ),
          leading: CircleAvatar(
            radius: 18,
            backgroundColor: statusColor.withOpacity(0.2),
            child: Icon(Icons.task_alt, color: statusColor, size: 22),
          ),
          title: Text(
            task.title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            maxLines: 2,
            softWrap: false,
            overflow: TextOverflow.visible,
          ),
          subtitle: Text(
            task.subtitle,
            maxLines: 2,
            overflow: TextOverflow.visible,
            style: const TextStyle(fontSize: 13, color: Colors.grey),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 3,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    task.status,
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 10,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 0),
              IconButton(
                icon: Padding(
                  padding: const EdgeInsets.only(left: 10, top: 5),
                  child: const Icon(Icons.edit, size: 22, color: Colors.blue),
                ),
                onPressed: onEdit,
              ),
              const SizedBox(width: 0),
              IconButton(
                icon: Padding(
                  padding: const EdgeInsets.only(left: 0, top: 5),
                  child: const Icon(Icons.delete, color: Colors.red, size: 22),
                ),
                onPressed: onDelete,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
