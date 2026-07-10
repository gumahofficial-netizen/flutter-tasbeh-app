import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/tasbeh_provider.dart';

class AddTasbehDialog extends StatefulWidget {
  const AddTasbehDialog({Key? key}) : super(key: key);

  @override
  State<AddTasbehDialog> createState() => _AddTasbehDialogState();
}

class _AddTasbehDialogState extends State<AddTasbehDialog> {
  late TextEditingController _nameController;
  late TextEditingController _targetController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _targetController = TextEditingController(text: '0');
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
      title: const Text('Add New Tasbeh'),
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

            context.read<TasbehProvider>().addTasbeh(name, target);
            Navigator.pop(context);

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('$name added!')),
            );
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}