import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../models/car_model.dart';
import '../providers/marketplace_provider.dart';
import '../widgets/responsive_layout.dart';
import '../services/localization_service.dart';

class CarDetailScreen extends StatefulWidget {
  final String carId;

  const CarDetailScreen({
    super.key,
    required this.carId,
  });

  @override
  State<CarDetailScreen> createState() => _CarDetailScreenState();
}

class _CarDetailScreenState extends State<CarDetailScreen> {
  int _activeImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MarketplaceProvider>();
    final carIndex = provider.allCars.indexWhere((c) => c.id == widget.carId);

    if (carIndex == -1) {
      return Scaffold(
        appBar: AppBar(title: Text('Car Details'.tr(context))),
        body: Center(
          child: Text('Car listing not found.'.tr(context), style: const TextStyle(color: AppColors.textMuted)),
        ),
      );
    }

    final car = provider.allCars[carIndex];
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final currencyFormat = NumberFormat.currency(locale: 'en_US', symbol: '\$', decimalDigits: 0);
    final mileageFormat = NumberFormat.decimalPattern('en_US');

    return Scaffold(
      appBar: AppBar(
        title: Text('${car.brand} ${car.model}'),
        actions: [
          IconButton(
            icon: Icon(
              car.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: car.isFavorite ? AppColors.danger : Colors.white,
            ),
            onPressed: () => provider.toggleFavorite(car.id),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isDesktop)
                // Desktop Layout (side by side)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left: Images gallery
                    Expanded(
                      flex: 3,
                      child: Column(
                        children: [
                          _buildMainImage(car),
                          const SizedBox(height: 12),
                          _buildImageThumbnails(car),
                          const SizedBox(height: 24),
                          _buildDescription(car),
                        ],
                      ),
                    ),
                    const SizedBox(width: 40),
                    // Right: Price & Specs & Contact panel
                    Expanded(
                      flex: 2,
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.surfaceLight),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildTitleAndPrice(car, currencyFormat),
                            const Divider(color: AppColors.surfaceLight, height: 32),
                            _buildSpecsGrid(car, mileageFormat),
                            const Divider(color: AppColors.surfaceLight, height: 32),
                            _buildSellerContactCard(context, car),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              else
                // Mobile Layout (vertical stack)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildMainImage(car),
                    const SizedBox(height: 12),
                    _buildImageThumbnails(car),
                    const SizedBox(height: 24),
                    _buildTitleAndPrice(car, currencyFormat),
                    const Divider(color: AppColors.surfaceLight, height: 32),
                    _buildSpecsGrid(car, mileageFormat),
                    const Divider(color: AppColors.surfaceLight, height: 32),
                    _buildDescription(car),
                    const Divider(color: AppColors.surfaceLight, height: 32),
                    _buildSellerContactCard(context, car),
                    const SizedBox(height: 40),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainImage(CarListing car) {
    return AspectRatio(
      aspectRatio: 16 / 10,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: AppColors.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 10,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Image.network(
            car.imageUrls.isNotEmpty ? car.imageUrls[_activeImageIndex] : '',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => const Center(
              child: Icon(Icons.directions_car, size: 80, color: AppColors.textMuted),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageThumbnails(CarListing car) {
    if (car.imageUrls.length <= 1) return const SizedBox.shrink();
    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: car.imageUrls.length,
        itemBuilder: (context, index) {
          final isSelected = index == _activeImageIndex;
          return GestureDetector(
            onTap: () {
              setState(() {
                _activeImageIndex = index;
              });
            },
            child: Container(
              width: 90,
              margin: const EdgeInsetsDirectional.only(end: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.surfaceLight,
                  width: 2.5,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  car.imageUrls[index],
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Center(
                    child: Icon(Icons.broken_image, size: 20, color: AppColors.textMuted),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTitleAndPrice(CarListing car, NumberFormat currencyFormat) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    car.brand.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.primaryLight,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    car.model,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                car.year.toString(),
                style: const TextStyle(
                  color: AppColors.primaryLight,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              'Asking Price: '.tr(context),
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 14,
              ),
            ),
            Text(
              currencyFormat.format(car.price),
              style: const TextStyle(
                color: AppColors.secondary,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSpecsGrid(CarListing car, NumberFormat mileageFormat) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 2.8,
      children: [
        _buildSpecTile(Icons.speed, 'Mileage'.tr(context), '${mileageFormat.format(car.mileage)} ${'miles'.tr(context)}'),
        _buildSpecTile(Icons.settings, 'Transmission'.tr(context), car.transmission.tr(context)),
        _buildSpecTile(Icons.local_gas_station, 'Fuel Type'.tr(context), car.fuelType.tr(context)),
        _buildSpecTile(Icons.palette, 'Exterior Color'.tr(context), car.color.tr(context)),
        _buildSpecTile(Icons.calendar_today, 'Year'.tr(context), car.year.toString()),
        _buildSpecTile(Icons.offline_bolt_outlined, 'Engine / Motor'.tr(context), car.engineSize.tr(context)),
      ],
    );
  }

  Widget _buildSpecTile(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.surfaceLight.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primaryLight, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: const TextStyle(color: AppColors.textMuted, fontSize: 10),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription(CarListing car) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Seller Description'.tr(context),
          style: const TextStyle(
            color: AppColors.text,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          car.description,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 14,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildSellerContactCard(BuildContext context, CarListing car) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contact Seller'.tr(context),
          style: const TextStyle(
            color: AppColors.text,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.background.withOpacity(0.6),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.surfaceLight),
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: AppColors.primary.withOpacity(0.2),
                radius: 24,
                child: Text(
                  car.ownerName[0].toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.primaryLight,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      car.ownerName,
                      style: const TextStyle(
                        color: AppColors.text,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Authorized Private Seller'.tr(context),
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        
        // Action buttons
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _showContactDialog(context, '${'Call'.tr(context)}: ${car.ownerName}', car.contactPhone),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.surfaceLight,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.phone),
                label: Text('Call'.tr(context)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _showContactDialog(context, '${'Email'.tr(context)}: ${car.ownerName}', car.contactEmail),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.surfaceLight,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.email),
                label: Text('Email'.tr(context)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => _showOfferDialog(context, car),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.secondary,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text('Make Offer'.tr(context), style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }

  void _showContactDialog(BuildContext context, String actionTitle, String contactInfo) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          title: Text(actionTitle, style: const TextStyle(color: AppColors.text)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('In a real app, this would open the native device client for phone/email.'.tr(context), style: const TextStyle(color: AppColors.textMuted)),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  contactInfo,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.secondary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Close'.tr(context), style: const TextStyle(color: AppColors.text)),
            ),
          ],
        );
      },
    );
  }

  void _showOfferDialog(BuildContext context, CarListing car) {
    final offerController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          title: Text('${'Make Offer'.tr(context)}: ${car.model}', style: const TextStyle(color: AppColors.text)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${'Asking Price: '.tr(context)} \$${NumberFormat.decimalPattern().format(car.price)}',
                style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: offerController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Your Offer (\$)'.tr(context),
                  labelStyle: const TextStyle(color: AppColors.textMuted),
                  border: const OutlineInputBorder(),
                  prefixText: '\$ ',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'.tr(context), style: const TextStyle(color: AppColors.danger)),
            ),
            ElevatedButton(
              onPressed: () {
                final offer = offerController.text;
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: AppColors.success,
                    content: Text('Your offer of {0} has been sent to {1}!'.tr(context, args: ['\$$offer', car.ownerName])),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
              child: Text('Send Offer'.tr(context), style: const TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }
}
