import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/car_model.dart';
import '../core/constants.dart';
import '../screens/car_detail_screen.dart';
import '../services/localization_service.dart';

class CarCard extends StatefulWidget {
  final CarListing car;
  final VoidCallback onFavoriteToggle;
  final bool showDeleteButton;
  final VoidCallback? onDelete;

  const CarCard({
    super.key,
    required this.car,
    required this.onFavoriteToggle,
    this.showDeleteButton = false,
    this.onDelete,
  });

  @override
  State<CarCard> createState() => _CarCardState();
}

class _CarCardState extends State<CarCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(locale: 'en_US', symbol: '\$', decimalDigits: 0);
    final mileageFormat = NumberFormat.decimalPattern('en_US');

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CarDetailScreen(carId: widget.car.id),
            ),
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: _isHovered 
              ? (Matrix4.identity()..translate(0, -6, 0)..scale(1.02)) 
              : Matrix4.identity(),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: _isHovered 
                    ? AppColors.primary.withOpacity(0.2) 
                    : Colors.black.withOpacity(0.3),
                blurRadius: _isHovered ? 16 : 8,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(
              color: _isHovered ? AppColors.primary.withOpacity(0.5) : AppColors.surfaceLight,
              width: 1.5,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Car Image & Overlays
                Stack(
                  children: [
                    Image.network(
                      widget.car.imageUrls.isNotEmpty
                          ? widget.car.imageUrls.first
                          : 'https://images.unsplash.com/photo-1549399542-7e3f8b79c341?w=800',
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          height: 180,
                          color: AppColors.surfaceLight,
                          child: const Center(
                            child: SizedBox(
                              width: 30,
                              height: 30,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                              ),
                            ),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 180,
                          color: AppColors.surfaceLight,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.directions_car, color: AppColors.textMuted, size: 40),
                              const SizedBox(height: 8),
                              Text('Image unavailable'.tr(context), style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                            ],
                          ),
                        );
                      },
                    ),
                    // Favorite button overlay
                    PositionedDirectional(
                      top: 12,
                      end: 12,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: Icon(
                            widget.car.isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: widget.car.isFavorite ? AppColors.danger : Colors.white,
                          ),
                          iconSize: 20,
                          onPressed: widget.onFavoriteToggle,
                        ),
                      ),
                    ),
                    // Year badge overlay
                    PositionedDirectional(
                      bottom: 12,
                      start: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          widget.car.year.toString(),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    if (widget.showDeleteButton && widget.onDelete != null)
                      PositionedDirectional(
                        top: 12,
                        start: 12,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.danger.withOpacity(0.9),
                            shape: BoxShape.circle,
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.white),
                            iconSize: 20,
                            onPressed: widget.onDelete,
                          ),
                        ),
                      ),
                  ],
                ),
                
                // Car details
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.car.brand.tr(context),
                        style: const TextStyle(
                          color: AppColors.primaryLight,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.car.model,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.text,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      
                      // Specs Row
                      Row(
                        children: [
                          _buildSpecBadge(Icons.speed, '${mileageFormat.format(widget.car.mileage)} ${'mi'.tr(context)}'),
                          const SizedBox(width: 8),
                          _buildSpecBadge(Icons.settings, widget.car.transmission.tr(context).split(' ').first),
                          const SizedBox(width: 8),
                          _buildSpecBadge(Icons.local_gas_station, widget.car.fuelType.tr(context)),
                        ],
                      ),
                      
                      const SizedBox(height: 16),
                      Divider(color: AppColors.surfaceLight, height: 1),
                      const SizedBox(height: 12),
                      
                      // Price & Action Button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'PRICE'.tr(context),
                                style: const TextStyle(
                                  color: AppColors.textMuted,
                                  fontSize: 9,
                                  letterSpacing: 1.5,
                                ),
                              ),
                              Text(
                                currencyFormat.format(widget.car.price),
                                style: const TextStyle(
                                  color: AppColors.secondary,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceLight,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                Text(
                                  'Details'.tr(context),
                                  style: const TextStyle(
                                    color: AppColors.text,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                const Icon(Icons.arrow_forward_ios, size: 10, color: AppColors.text),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSpecBadge(IconData icon, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        decoration: BoxDecoration(
          color: AppColors.background.withOpacity(0.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 12, color: AppColors.textMuted),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
