import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/tasbeh_model.dart';
import '../providers/tasbeh_provider.dart';

class EditTasbehDialog extends StatefulWidget {
  final int index;
  final TasbehModel tasbeh;

  const EditTasbehDialog({
    Key? key,
    required this.index,
    required this.tasbeh,
  }) : super(key: key);

  @override
  State<EditTasbehDialog> createState() => _EditTasbehDialogState();
}

class _EditTasbehDialogState extends State<EditTasbehDialog> {
  late TextEditingController _nameController;
  late TextEditingController _targetController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.tasbeh.name);
    _targetController =
        TextEditingController(text: widget.tasbeh.targetCount.toString());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _targetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Tasbeh'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              hintText: 'Enter tasbeh name',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              prefixIcon: const Icon(Icons.edit),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _targetController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'Target count (0 for unlimited)',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              prefixIcon: const Icon(Icons.flag),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            if (_nameController.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Please enter a name')),
              );
              return;
            }

            final name = _nameController.text.trim();
            final target = int.tryParse(_targetController.text) ?? 0;

            context
                .read<TasbehProvider>()
                .updateTasbeh(widget.index, name, target);
            Navigator.pop(context);

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Updated!')),
            );
          },
          child: const Text('Update'),
        ),
      ],
    );
  }
}