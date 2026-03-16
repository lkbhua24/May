import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/store_record.dart';
import '../../data/services/storage_service.dart';
import '../../core/constants/app_constants.dart';
import 'widgets/store_card.dart';

class StoreListScreen extends StatelessWidget {
  const StoreListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Store List'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              // TODO: Implement Filter
            },
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: StorageService().listenToStoreRecords(),
        builder: (context, Box<StoreRecord> box, _) {
          if (box.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.storefront_outlined, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'No stores yet',
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => context.push('/store/add'),
                    child: const Text('Add Your First Store'),
                  ),
                ],
              ),
            );
          }

          // Sort by creation date (newest first)
          final stores = box.values.toList()
            ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

          return ListView.builder(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            itemCount: stores.length,
            itemBuilder: (context, index) {
              final store = stores[index];
              return StoreCard(
                record: store,
                onTap: () {
                  // TODO: Navigate to Store Detail
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/store/add'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
