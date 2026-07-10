import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/tasbeh_model.dart';
import '../providers/tasbeh_provider.dart';
import 'edit_tasbeh_dialog.dart';

class TasbehCard extends StatelessWidget {
  final int index;
  final TasbehModel tasbeh;

  const TasbehCard({
    Key? key,
    required this.index,
    required this.tasbeh,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isTargetReached =
        context.read<TasbehProvider>().isTargetReached(index);

    return Card(
      elevation: isTargetReached ? 8 : 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: isTargetReached
            ? BorderSide(
                color: theme.primaryColor,
                width: 2,
              )
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: () {
          context.read<TasbehProvider>().incrementCount(index);
        },
        onLongPress: () {
          _showOptions(context);
        },
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Background gradient if target is reached
            if (isTargetReached)
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      theme.primaryColor.withOpacity(0.1),
                      theme.primaryColor.withOpacity(0.05),
                    ],
                  ),
                ),
              ),
            // Main content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top row: Name and menu
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          tasbeh.name,
                          style: theme.textTheme.headlineMedium,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      PopupMenuButton(
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            child: const Text('Edit'),
                            onTap: () {
                              Future.delayed(const Duration(milliseconds: 100),
                                  () {
                                _showEditDialog(context);
                              });
                            },
                          ),
                          PopupMenuItem(
                            child: const Text('Reset'),
                            onTap: () {
                              context
                                  .read<TasbehProvider>()
                                  .resetCount(index);
                            },
                          ),
                          PopupMenuItem(
                            child: const Text('Delete'),
                            onTap: () {
                              context
                                  .read<TasbehProvider>()
                                  .removeTasbeh(index);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                  // Middle: Large count display
                  Center(
                    child: Column(
                      children: [
                        Text(
                          tasbeh.count.toString(),
                          style: theme.textTheme.headlineLarge?.copyWith(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (tasbeh.targetCount > 0)
                          Text(
                            '/ ${tasbeh.targetCount}',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                      ],
                    ),
                  ),
                  // Bottom: Progress or controls
                  if (tasbeh.targetCount > 0)
                    Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: tasbeh.count / tasbeh.targetCount,
                            minHeight: 6,
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (isTargetReached)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: theme.primaryColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'Target Reached! 🎉',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    )
                  else
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: () {
                            context
                                .read<TasbehProvider>()
                                .decrementCount(index);
                          },
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Edit'),
              onTap: () {
                Navigator.pop(context);
                _showEditDialog(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.refresh),
              title: const Text('Reset'),
              onTap: () {
                Navigator.pop(context);
                context.read<TasbehProvider>().resetCount(index);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text('Delete', style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pop(context);
                context.read<TasbehProvider>().removeTasbeh(index);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showEditDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => EditTasbehDialog(
        index: index,
        tasbeh: tasbeh,
      ),
    );
  }
}