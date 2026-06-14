import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../providers/marketplace_provider.dart';
import '../widgets/car_card.dart';
import '../widgets/responsive_layout.dart';
import '../services/localization_service.dart';

class MyListingsScreen extends StatelessWidget {
  const MyListingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MarketplaceProvider>();
    final userCars = provider.userCars;
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: Text('My Garage Listings'.tr(context)),
      ),
      body: SafeArea(
        child: provider.isLoading
            ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
            : userCars.isEmpty
                ? _buildEmptyState(context, provider)
                : GridView.builder(
                    padding: const EdgeInsets.all(20.0),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isDesktop ? 3 : (size.width > 600 ? 2 : 1),
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.8,
                    ),
                    itemCount: userCars.length,
                    itemBuilder: (context, index) {
                      final car = userCars[index];
                      return CarCard(
                        car: car,
                        onFavoriteToggle: () => provider.toggleFavorite(car.id),
                        showDeleteButton: true,
                        onDelete: () => _confirmDelete(context, provider, car.id, '${car.brand} ${car.model}'),
                      );
                    },
                  ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, MarketplaceProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.surfaceLight, width: 2),
              ),
              child: const Icon(
                Icons.directions_car,
                size: 60,
                color: AppColors.primaryLight,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Garage is Empty'.tr(context),
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'List your vehicle on AutoSphere to sell it at the best market value.'.tr(context),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                provider.setTabIndex(2); // Go to Sell tab
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              icon: const Icon(Icons.add_circle),
              label: Text('Sell Your Car Now'.tr(context)),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, MarketplaceProvider provider, String id, String carTitle) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          title: Text('Delete Listing'.tr(context), style: const TextStyle(color: AppColors.text)),
          content: Text(
            'Are you sure you want to permanently delete your listing for {0}?'.tr(context, args: [carTitle]),
            style: const TextStyle(color: AppColors.textMuted),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'.tr(context), style: const TextStyle(color: AppColors.text)),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(context);
                final success = await provider.deleteCarListing(id);
                if (context.mounted) {
                  if (success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: AppColors.success,
                        content: Text('Listing deleted successfully.'.tr(context)),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: AppColors.danger,
                        content: Text('Failed to delete listing.'.tr(context)),
                      ),
                    );
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.danger,
                foregroundColor: Colors.white,
              ),
              child: Text('Delete'.tr(context)),
            ),
          ],
        );
      },
    );
  }
}
