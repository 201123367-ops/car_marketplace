import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../providers/marketplace_provider.dart';
import '../services/localization_service.dart';
import '../widgets/responsive_layout.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'add_listing_screen.dart';
import 'favorites_screen.dart';
import 'my_listings_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {

  final List<Widget> _screens = [
    const HomeScreen(),
    const SearchScreen(),
    const AddListingScreen(),
    const FavoritesScreen(),
    const MyListingsScreen(),
  ];

  void _showLanguageSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        final provider = Provider.of<MarketplaceProvider>(context);
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
                child: Text(
                  'Select Language'.tr(context),
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Divider(color: AppColors.surfaceLight),
              _buildLanguageOption(
                context,
                title: 'English',
                code: 'en',
                currentCode: provider.currentLocaleCode,
                flag: '🇬🇧',
              ),
              _buildLanguageOption(
                context,
                title: 'العربية',
                code: 'ar',
                currentCode: provider.currentLocaleCode,
                flag: '🇸🇦',
              ),
              _buildLanguageOption(
                context,
                title: 'کوردیی سۆرانی',
                code: 'ckb',
                currentCode: provider.currentLocaleCode,
                flag: '☀️',
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLanguageOption(
    BuildContext context, {
    required String title,
    required String code,
    required String currentCode,
    required String flag,
  }) {
    final isSelected = code == currentCode;
    return ListTile(
      leading: Text(flag, style: const TextStyle(fontSize: 24)),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? AppColors.primaryLight : AppColors.text,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: isSelected
          ? const Icon(Icons.check_circle, color: AppColors.primaryLight)
          : null,
      onTap: () {
        Provider.of<MarketplaceProvider>(context, listen: false).setLocale(code);
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MarketplaceProvider>();
    final selectedIndex = provider.currentTabIndex;
    final isDesktop = ResponsiveLayout.isDesktop(context);

    final List<NavigationDestination> destinations = [
      NavigationDestination(
        icon: const Icon(Icons.explore_outlined),
        selectedIcon: const Icon(Icons.explore, color: AppColors.primaryLight),
        label: 'Explore'.tr(context),
      ),
      NavigationDestination(
        icon: const Icon(Icons.search),
        selectedIcon: const Icon(Icons.search, color: AppColors.primaryLight),
        label: 'Search'.tr(context),
      ),
      NavigationDestination(
        icon: const Icon(Icons.add_circle_outline),
        selectedIcon: const Icon(Icons.add_circle, color: AppColors.primaryLight),
        label: 'Sell Car'.tr(context),
      ),
      NavigationDestination(
        icon: const Icon(Icons.favorite_border),
        selectedIcon: const Icon(Icons.favorite, color: AppColors.danger),
        label: 'Saved'.tr(context),
      ),
      NavigationDestination(
        icon: const Icon(Icons.directions_car_outlined),
        selectedIcon: const Icon(Icons.directions_car, color: AppColors.primaryLight),
        label: 'My Garage'.tr(context),
      ),
    ];

    if (isDesktop) {
      return Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () => _showLanguageSelector(context),
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(Icons.translate),
        ),
        body: Row(
          children: [
            // Desktop Sidebar Navigation
            NavigationRail(
              selectedIndex: selectedIndex,
              onDestinationSelected: (index) {
                provider.setTabIndex(index);
              },
              backgroundColor: AppColors.surface,
              labelType: NavigationRailLabelType.all,
              leading: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.directions_car,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'AutoSphere'.tr(context),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
              destinations: destinations.map((destination) {
                return NavigationRailDestination(
                  icon: destination.icon,
                  selectedIcon: destination.selectedIcon,
                  label: Text(
                    destination.label,
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                );
              }).toList(),
            ),
            const VerticalDivider(thickness: 1, width: 1, color: AppColors.surfaceLight),
            // Screen content
            Expanded(
              child: ClipRect(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 350),
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    return FadeTransition(opacity: animation, child: child);
                  },
                  child: _screens[selectedIndex],
                ),
              ),
            ),
          ],
        ),
      );
    }

    // Mobile Navigation Bottom Bar
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showLanguageSelector(context),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.translate),
      ),
      body: ClipRect(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: _screens[selectedIndex],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          provider.setTabIndex(index);
        },
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primary.withOpacity(0.2),
        destinations: destinations,
      ),
    );
  }
}
