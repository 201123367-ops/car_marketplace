import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../providers/marketplace_provider.dart';
import '../widgets/car_card.dart';
import '../widgets/filter_widgets.dart';
import '../widgets/responsive_layout.dart';
import '../services/localization_service.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Synchronize initial query from provider (e.g. if set from Home screen)
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<MarketplaceProvider>(context, listen: false);
      _searchController.text = provider.searchQuery;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MarketplaceProvider>();
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final size = MediaQuery.of(context).size;
    final results = provider.filteredCars;

    // Keep text controller synchronized with provider searches (e.g. on clear all)
    if (_searchController.text != provider.searchQuery) {
      _searchController.text = provider.searchQuery;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Find Vehicles'.tr(context)),
        actions: [
          if (!isDesktop)
            Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.tune),
                  onPressed: () => _showMobileFilters(context, provider),
                ),
                // Indicator badge if active filters exist
                if (provider.selectedBrand != null ||
                    provider.selectedColor != null ||
                    provider.selectedTransmission != null ||
                    provider.selectedFuelType != null ||
                    provider.minPrice > 0 ||
                    provider.maxPrice < 250000 ||
                    provider.minYear > 2000 ||
                    provider.maxYear < 2026)
                  PositionedDirectional(
                    end: 8,
                    top: 8,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.secondary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          const SizedBox(width: 8),
        ],
      ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Desktop sidebar filters
          if (isDesktop)
            Container(
              width: 320,
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(
                  right: BorderSide(color: AppColors.surfaceLight, width: 1),
                ),
              ),
              child: FilterContent(provider: provider),
            ),
          
          // Main content grid
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Search Bar & Results summary
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.surfaceLight, width: 1.5),
                        ),
                        child: TextField(
                          controller: _searchController,
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                          onChanged: provider.setSearchQuery,
                          decoration: InputDecoration(
                            hintText: 'Search brand, model, description...'.tr(context),
                            hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
                            prefixIcon: const Icon(Icons.search, color: AppColors.textMuted),
                            suffixIcon: provider.searchQuery.isNotEmpty
                                ? IconButton(
                                    icon: const Icon(Icons.clear, color: AppColors.textMuted),
                                    onPressed: () {
                                      _searchController.clear();
                                      provider.setSearchQuery('');
                                    },
                                  )
                                : null,
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            results.length == 1
                                ? 'Showing {0} result'.tr(context, args: [results.length.toString()])
                                : 'Showing {0} results'.tr(context, args: [results.length.toString()]),
                            style: const TextStyle(
                              color: AppColors.text,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (provider.selectedBrand != null ||
                              provider.selectedColor != null ||
                              provider.selectedTransmission != null ||
                              provider.selectedFuelType != null ||
                              provider.searchQuery.isNotEmpty ||
                              provider.minPrice > 0 ||
                              provider.maxPrice < 250000 ||
                              provider.minYear > 2000 ||
                              provider.maxYear < 2026)
                            GestureDetector(
                              onTap: provider.clearFilters,
                              child: Row(
                                children: [
                                  const Icon(Icons.refresh, size: 14, color: AppColors.danger),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Reset Filters'.tr(context),
                                    style: const TextStyle(
                                      color: AppColors.danger,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Results List / Grid
                Expanded(
                  child: provider.isLoading
                      ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
                      : results.isEmpty
                          ? _buildNoResultsView(provider)
                          : GridView.builder(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: isDesktop ? 2 : (size.width > 600 ? 2 : 1),
                                crossAxisSpacing: 16,
                                mainAxisSpacing: 16,
                                childAspectRatio: 0.8,
                              ),
                              itemCount: results.length,
                              itemBuilder: (context, index) {
                                final car = results[index];
                                return CarCard(
                                  car: car,
                                  onFavoriteToggle: () => provider.toggleFavorite(car.id),
                                );
                              },
                            ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoResultsView(MarketplaceProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.search_off,
              size: 80,
              color: AppColors.textMuted,
            ),
            const SizedBox(height: 16),
            Text(
              'No Vehicles Found'.tr(context),
              style: const TextStyle(
                color: AppColors.text,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try broadening your search query or loosening your filters.'.tr(context),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: provider.clearFilters,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
              icon: const Icon(Icons.refresh),
              label: Text('Reset All Filters'.tr(context)),
            ),
          ],
        ),
      ),
    );
  }

  void _showMobileFilters(BuildContext context, MarketplaceProvider provider) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.85,
          maxChildSize: 0.95,
          minChildSize: 0.5,
          expand: false,
          builder: (context, scrollController) {
            return Column(
              children: [
                // Top notch bar
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Expanded(
                  child: ListenableBuilder(
                    listenable: provider,
                    builder: (context, _) {
                      return FilterContent(provider: provider);
                    },
                  ),
                ),
                // Apply filters button
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    border: Border(top: BorderSide(color: AppColors.surfaceLight, width: 1)),
                  ),
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: Text('Apply Filters'.tr(context), style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
