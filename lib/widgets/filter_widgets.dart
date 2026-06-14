import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../providers/marketplace_provider.dart';
import '../core/constants.dart';
import '../services/localization_service.dart';

class FilterContent extends StatelessWidget {
  final MarketplaceProvider provider;
  final bool showHeader;

  const FilterContent({
    super.key,
    required this.provider,
    this.showHeader = true,
  });

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(locale: 'en_US', symbol: '\$', decimalDigits: 0);
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showHeader) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.tune, color: AppColors.primary),
                    const SizedBox(width: 8),
                    Text(
                      'Filters'.tr(context),
                      style: const TextStyle(
                        color: AppColors.text,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: provider.clearFilters,
                  child: Text(
                    'Clear All'.tr(context),
                    style: const TextStyle(color: AppColors.danger, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const Divider(color: AppColors.surfaceLight, height: 24),
          ],

          // Brands selection
          Text(
            'BRAND'.tr(context),
            style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilterChip(
                selected: provider.selectedBrand == null,
                label: Text('All Brands'.tr(context)),
                selectedColor: AppColors.primary.withOpacity(0.3),
                checkmarkColor: AppColors.primaryLight,
                labelStyle: TextStyle(
                  color: provider.selectedBrand == null ? AppColors.text : AppColors.textMuted,
                  fontSize: 12,
                ),
                backgroundColor: AppColors.surfaceLight,
                onSelected: (_) => provider.setSelectedBrand(null),
              ),
              ...AppConstants.brands.map((brand) {
                final isSelected = provider.selectedBrand == brand;
                return FilterChip(
                  selected: isSelected,
                  label: Text(brand.tr(context)),
                  selectedColor: AppColors.primary.withOpacity(0.3),
                  checkmarkColor: AppColors.primaryLight,
                  labelStyle: TextStyle(
                    color: isSelected ? AppColors.text : AppColors.textMuted,
                    fontSize: 12,
                  ),
                  backgroundColor: AppColors.surfaceLight,
                  onSelected: (_) => provider.setSelectedBrand(brand),
                );
              }),
            ],
          ),
          const Divider(color: AppColors.surfaceLight, height: 32),

          // Price range
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'PRICE RANGE'.tr(context),
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              Text(
                '${currencyFormat.format(provider.minPrice)} - ${currencyFormat.format(provider.maxPrice)}',
                style: const TextStyle(
                  color: AppColors.secondary,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          RangeSlider(
            values: RangeValues(provider.minPrice, provider.maxPrice),
            min: 0,
            max: 250000,
            divisions: 50,
            activeColor: AppColors.primary,
            inactiveColor: AppColors.surfaceLight,
            onChanged: (RangeValues values) {
              provider.setPriceRange(values.start, values.end);
            },
          ),
          const Divider(color: AppColors.surfaceLight, height: 32),

          // Year range
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'YEAR RANGE'.tr(context),
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              Text(
                '${provider.minYear} - ${provider.maxYear}',
                style: const TextStyle(
                  color: AppColors.secondary,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          RangeSlider(
            values: RangeValues(provider.minYear.toDouble(), provider.maxYear.toDouble()),
            min: 2000,
            max: 2026,
            divisions: 26,
            activeColor: AppColors.primary,
            inactiveColor: AppColors.surfaceLight,
            onChanged: (RangeValues values) {
              provider.setYearRange(values.start.round(), values.end.round());
            },
          ),
          const Divider(color: AppColors.surfaceLight, height: 32),

          // Dropdowns layout
          _buildDropdownFilter(
            context: context,
            label: 'BODY COLOR',
            value: provider.selectedColor,
            items: AppConstants.colors,
            onChanged: provider.setSelectedColor,
            hint: 'Select Color',
          ),
          const SizedBox(height: 20),
          _buildDropdownFilter(
            context: context,
            label: 'TRANSMISSION',
            value: provider.selectedTransmission,
            items: AppConstants.transmissions,
            onChanged: provider.setSelectedTransmission,
            hint: 'Select Transmission',
          ),
          const SizedBox(height: 20),
          _buildDropdownFilter(
            context: context,
            label: 'FUEL TYPE',
            value: provider.selectedFuelType,
            items: AppConstants.fuelTypes,
            onChanged: provider.setSelectedFuelType,
            hint: 'Select Fuel Type',
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownFilter({
    required BuildContext context,
    required String label,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
    required String hint,
  }) {
    String allLabel = 'All';
    if (label == 'BODY COLOR') {
      allLabel = 'All colors'.tr(context);
    } else if (label == 'TRANSMISSION') {
      allLabel = 'All transmissions'.tr(context);
    } else if (label == 'FUEL TYPE') {
      allLabel = 'All fuel types'.tr(context);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.tr(context),
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.surfaceLight, width: 1.5),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              hint: Text(hint.tr(context), style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
              dropdownColor: AppColors.surface,
              icon: const Icon(Icons.expand_more, color: AppColors.textMuted),
              isExpanded: true,
              style: const TextStyle(color: AppColors.text, fontSize: 14),
              items: [
                DropdownMenuItem<String>(
                  value: null,
                  child: Text(allLabel),
                ),
                ...items.map((item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Text(item.tr(context)),
                  );
                }),
              ],
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
