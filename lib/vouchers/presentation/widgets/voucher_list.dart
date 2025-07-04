// lib/features/vouchers/presentation/widgets/voucher_list.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:prosperi/vouchers/presentation/widgets/voucher_card.dart';

import '../providers/voucher_providers.dart';

class VoucherList extends ConsumerWidget {
  final String ownerAddress;

  const VoucherList({super.key, required this.ownerAddress});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vouchersAsync = ref.watch(ownerVouchersProvider(ownerAddress));

    return vouchersAsync.when(
      data: (vouchers) {
        if (vouchers.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.card_giftcard_outlined,
                  size: 80,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  'No vouchers yet',
                  style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    // Navigate to create/buy voucher screen
                  },
                  child: const Text('Get Vouchers'),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: vouchers.length,
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemBuilder: (context, index) {
            return VoucherCard(voucher: vouchers[index]);
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 60, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              'Failed to load vouchers',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              error.toString(),
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ref.refresh(ownerVouchersProvider(ownerAddress));
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
