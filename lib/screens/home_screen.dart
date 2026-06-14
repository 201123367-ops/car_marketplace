import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../providers/marketplace_provider.dart';
import '../widgets/car_card.dart';
import '../widgets/responsive_layout.dart';
import '../services/localization_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MarketplaceProvider>();
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: provider.init,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero Banner Section
                _buildHeroBanner(context, isDesktop, size),
                
                // Popular Brands Categories
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Browse by Brand'.tr(context),
                        style: const TextStyle(
                          color: AppColors.text,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          // Jump to search page
                          provider.clearFilters();
                          _switchToSearchTab(context);
                        },
                        child: Text(
                          'View All'.tr(context),
                          style: const TextStyle(color: AppColors.primaryLight),
                        ),
                      )
                    ],
                  ),
                ),
                
                // Brand scroll list
                _buildBrandHorizontalList(context, provider),

                // Featured / Recent Cars Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                  child: Text(
                    'Featured Vehicles'.tr(context),
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // Cars Grid
                provider.isLoading
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(40.0),
                          child: CircularProgressIndicator(color: AppColors.primary),
                        ),
                      )
                    : provider.allCars.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(40.0),
                              child: Text(
                                'No listings available. Add a new listing!'.tr(context),
                                style: const TextStyle(color: AppColors.textMuted),
                              ),
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: isDesktop ? 3 : (size.width > 600 ? 2 : 1),
                                crossAxisSpacing: 20,
                                mainAxisSpacing: 20,
                                childAspectRatio: 0.8,
                              ),
                              itemCount: provider.allCars.length > 6 ? 6 : provider.allCars.length,
                              itemBuilder: (context, index) {
                                final car = provider.allCars[index];
                                return CarCard(
                                  car: car,
                                  onFavoriteToggle: () => provider.toggleFavorite(car.id),
                                );
                              },
                            ),
                          ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroBanner(BuildContext context, bool isDesktop, Size size) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(20),
      padding: EdgeInsets.symmetric(
        horizontal: isDesktop ? 40 : 20,
        vertical: isDesktop ? 60 : 30,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: AppColors.accentGradient,
        image: const DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=1600&auto=format&fit=crop&q=80'),
          fit: BoxFit.cover,
          opacity: 0.25,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star, color: AppColors.warning, size: 16),
                const SizedBox(width: 4),
                Text(
                  'Premium Dealership'.tr(context),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            isDesktop ? 'Discover the Future\nof High Performance'.tr(context) : 'Discover the Future\nof Performance'.tr(context),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              height: 1.2,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Explore premium curated listings with instant local details.'.tr(context),
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 24),
          // Search Input Bar
          Container(
            height: 55,
            decoration: BoxDecoration(
              color: AppColors.background.withOpacity(0.95),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 10,
                ),
              ],
            ),
            child: TextField(
              style: const TextStyle(color: Colors.white),
              onSubmitted: (val) {
                final provider = Provider.of<MarketplaceProvider>(context, listen: false);
                provider.setSearchQuery(val);
                _switchToSearchTab(context);
              },
              decoration: InputDecoration(
                hintText: 'Search for Tesla, M4, Porsche...'.tr(context),
                hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 14),
                prefixIcon: const Icon(Icons.search, color: AppColors.primaryLight),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBrandHorizontalList(BuildContext context, MarketplaceProvider provider) {
    return SizedBox(
      height: 95,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: AppConstants.brands.length,
        itemBuilder: (context, index) {
          final brand = AppConstants.brands[index];
          final brandImg = AppConstants.brandImages[brand] ?? '';
          return GestureDetector(
            onTap: () {
              provider.clearFilters();
              provider.setSelectedBrand(brand);
              _switchToSearchTab(context);
            },
            child: Container(
              width: 90,
              margin: const EdgeInsetsDirectional.only(end: 12),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.surfaceLight),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: brandImg.isNotEmpty
                        ? Image.network(
                            brandImg,
                            height: 35,
                            width: 50,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(Icons.directions_car, size: 24),
                          )
                        : const Icon(Icons.directions_car, size: 24),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    brand.tr(context),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _switchToSearchTab(BuildContext context) {
    Provider.of<MarketplaceProvider>(context, listen: false).setTabIndex(1);
  }
}
