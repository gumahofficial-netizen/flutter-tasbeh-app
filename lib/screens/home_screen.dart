import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/tasbeh_provider.dart';
import '../widgets/tasbeh_card.dart';
import '../widgets/add_tasbeh_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Initialize the provider when the screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TasbehProvider>().initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasbeh Counter'),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<TasbehProvider>().resetAll();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('All counters reset'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<TasbehProvider>(
        builder: (context, provider, child) {
          if (!provider.isInitialized) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (provider.tasbehs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.favorite, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  const Text('No tasbehs yet'),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () {
                      _showAddTasbehDialog(context);
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add Tasbeh'),
                  ),
                ],
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
            ),
            itemCount: provider.tasbehs.length,
            itemBuilder: (context, index) {
              return TasbehCard(
                index: index,
                tasbeh: provider.tasbehs[index],
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddTasbehDialog(context);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddTasbehDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const AddTasbehDialog(),
    );
  }
}