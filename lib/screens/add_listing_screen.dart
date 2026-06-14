import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../models/car_model.dart';
import '../providers/marketplace_provider.dart';
import '../services/localization_service.dart';

class AddListingScreen extends StatefulWidget {
  const AddListingScreen({super.key});

  @override
  State<AddListingScreen> createState() => _AddListingScreenState();
}

class _AddListingScreenState extends State<AddListingScreen> {
  final _formKey = GlobalKey<FormState>();

  // Form Field States
  String? _brand;
  String _model = '';
  int? _year;
  double? _price;
  int? _mileage;
  String? _color;
  String? _transmission;
  String? _fuelType;
  String _engineSize = '';
  String _description = '';
  String _imageUrl = '';
  
  // Contact Info
  String _ownerName = 'Alex Mercer'; // Default placeholder name
  String _contactPhone = '+1 (555) 777-8899';
  String _contactEmail = 'alex.mercer@example.com';

  bool _useBrandPresetImage = true;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MarketplaceProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Sell Your Car'.tr(context)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Listing Information'.tr(context),
                  style: const TextStyle(color: AppColors.text, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Provide detailed specifications to attract premium buyers.'.tr(context),
                  style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
                ),
                const SizedBox(height: 20),

                // Brand Dropdown
                _buildDropdownField(
                  label: 'Brand *',
                  value: _brand,
                  items: AppConstants.brands,
                  onChanged: (val) {
                    setState(() {
                      _brand = val;
                      // Autofill image URL with preset brand image
                      if (_useBrandPresetImage && val != null) {
                        _imageUrl = AppConstants.brandImages[val] ?? '';
                      }
                    });
                  },
                  validator: (val) => val == null ? 'Please select a brand'.tr(context) : null,
                ),
                const SizedBox(height: 16),

                // Model Text
                _buildTextField(
                  label: 'Model *',
                  hint: 'e.g. Model Y, GT3 RS, Mustang',
                  onSaved: (val) => _model = val ?? '',
                  validator: (val) => val == null || val.trim().isEmpty ? 'Please enter a model'.tr(context) : null,
                ),
                const SizedBox(height: 16),

                // Year & Price (Side by Side)
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        label: 'Year *',
                        hint: 'e.g. 2024',
                        keyboardType: TextInputType.number,
                        onSaved: (val) => _year = int.tryParse(val ?? ''),
                        validator: (val) {
                          final numVal = int.tryParse(val ?? '');
                          if (numVal == null || numVal < 1900 || numVal > 2026) {
                            return 'Enter year (1900-2026)'.tr(context);
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildTextField(
                        label: 'Price (\$) *',
                        hint: 'e.g. 45000',
                        keyboardType: TextInputType.number,
                        onSaved: (val) => _price = double.tryParse(val ?? ''),
                        validator: (val) {
                          final numVal = double.tryParse(val ?? '');
                          if (numVal == null || numVal <= 0) {
                            return 'Enter valid price'.tr(context);
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Mileage & Engine Size (Side by Side)
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        label: 'Mileage (mi) *',
                        hint: 'e.g. 15000',
                        keyboardType: TextInputType.number,
                        onSaved: (val) => _mileage = int.tryParse(val ?? ''),
                        validator: (val) {
                          final numVal = int.tryParse(val ?? '');
                          if (numVal == null || numVal < 0) {
                            return 'Enter mileage'.tr(context);
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildTextField(
                        label: 'Engine Size / Power',
                        hint: 'e.g. 3.0L Twin-Turbo',
                        onSaved: (val) => _engineSize = val ?? '',
                        validator: (val) => val == null || val.trim().isEmpty ? 'Please specify engine specs'.tr(context) : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Specs Dropdowns
                _buildDropdownField(
                  label: 'Transmission *',
                  value: _transmission,
                  items: AppConstants.transmissions,
                  onChanged: (val) => setState(() => _transmission = val),
                  validator: (val) => val == null ? 'Select transmission'.tr(context) : null,
                ),
                const SizedBox(height: 16),
                _buildDropdownField(
                  label: 'Fuel Type *',
                  value: _fuelType,
                  items: AppConstants.fuelTypes,
                  onChanged: (val) => setState(() => _fuelType = val),
                  validator: (val) => val == null ? 'Select fuel type'.tr(context) : null,
                ),
                const SizedBox(height: 16),
                _buildDropdownField(
                  label: 'Color *',
                  value: _color,
                  items: AppConstants.colors,
                  onChanged: (val) => setState(() => _color = val),
                  validator: (val) => val == null ? 'Select color'.tr(context) : null,
                ),
                const SizedBox(height: 24),

                // Images Section
                Text(
                  'Vehicle Images'.tr(context),
                  style: const TextStyle(color: AppColors.text, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Checkbox(
                      value: _useBrandPresetImage,
                      activeColor: AppColors.primary,
                      onChanged: (val) {
                        setState(() {
                          _useBrandPresetImage = val ?? true;
                          if (_useBrandPresetImage && _brand != null) {
                            _imageUrl = AppConstants.brandImages[_brand] ?? '';
                          }
                        });
                      },
                    ),
                    Expanded(
                      child: Text(
                        'Use premium brand photo preset (Recommended)'.tr(context),
                        style: const TextStyle(color: AppColors.text, fontSize: 13),
                      ),
                    ),
                  ],
                ),
                if (!_useBrandPresetImage) ...[
                  const SizedBox(height: 8),
                  _buildTextField(
                    label: 'Custom Image URL',
                    hint: 'https://images.unsplash.com/...',
                    keyboardType: TextInputType.url,
                    onSaved: (val) => _imageUrl = val ?? '',
                    validator: (val) {
                      if (!_useBrandPresetImage && (val == null || val.trim().isEmpty)) {
                        return 'Please enter custom image URL'.tr(context);
                      }
                      return null;
                    },
                  ),
                ],
                
                // Photo Preview Box
                const SizedBox(height: 16),
                if (_imageUrl.isNotEmpty || (_brand != null && _useBrandPresetImage))
                  Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.surfaceLight),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        _useBrandPresetImage
                            ? (AppConstants.brandImages[_brand] ?? '')
                            : _imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Center(
                          child: Icon(Icons.broken_image, size: 40, color: AppColors.textMuted),
                        ),
                      ),
                    ),
                  ),

                const Divider(color: AppColors.surfaceLight, height: 40),

                // Description
                Text(
                  'Detailed Description'.tr(context),
                  style: const TextStyle(color: AppColors.text, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                _buildTextField(
                  label: 'Describe your car *',
                  hint: 'Highlight options, modifications, history, and status.',
                  maxLines: 4,
                  onSaved: (val) => _description = val ?? '',
                  validator: (val) => val == null || val.trim().isEmpty ? 'Please enter a description'.tr(context) : null,
                ),

                const Divider(color: AppColors.surfaceLight, height: 40),

                // Contact Details
                Text(
                  'Seller Contact Details'.tr(context),
                  style: const TextStyle(color: AppColors.text, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  label: 'Full Name',
                  hint: 'Alex Mercer',
                  onSaved: (val) => _ownerName = val ?? 'Alex Mercer',
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  label: 'Phone Number',
                  hint: '+1 (555) 777-8899',
                  keyboardType: TextInputType.phone,
                  onSaved: (val) => _contactPhone = val ?? '+1 (555) 777-8899',
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  label: 'Email Address',
                  hint: 'alex.mercer@example.com',
                  keyboardType: TextInputType.emailAddress,
                  onSaved: (val) => _contactEmail = val ?? 'alex.mercer@example.com',
                ),
                const SizedBox(height: 32),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: provider.isLoading ? null : () => _submitForm(context, provider),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: AppColors.surfaceLight,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: provider.isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            'Publish Listing'.tr(context),
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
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

  Widget _buildTextField({
    required String label,
    required String hint,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    required FormFieldSetter<String> onSaved,
    FormFieldValidator<String>? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.tr(context),
          style: const TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        TextFormField(
          maxLines: maxLines,
          keyboardType: keyboardType,
          style: const TextStyle(color: Colors.white, fontSize: 14),
          decoration: InputDecoration(
            hintText: hint.tr(context),
            hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
            filled: true,
            fillColor: AppColors.surface,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.surfaceLight, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.danger, width: 1.5),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.danger, width: 1.5),
            ),
          ),
          onSaved: onSaved,
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    required FormFieldValidator<String>? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.tr(context),
          style: const TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.surfaceLight, width: 1.5),
          ),
          child: DropdownButtonFormField<String>(
            value: value,
            dropdownColor: AppColors.surface,
            decoration: const InputDecoration(border: InputBorder.none),
            icon: const Icon(Icons.expand_more, color: AppColors.textMuted),
            style: const TextStyle(color: Colors.white, fontSize: 14),
            items: items.map((item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(item.tr(context)),
              );
            }).toList(),
            onChanged: onChanged,
            validator: validator,
          ),
        ),
      ],
    );
  }

  void _submitForm(BuildContext context, MarketplaceProvider provider) async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      
      final String resolvedImage = _useBrandPresetImage 
          ? (AppConstants.brandImages[_brand] ?? '')
          : _imageUrl;

      final newListing = CarListing(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        brand: _brand!,
        model: _model,
        year: _year!,
        price: _price!,
        mileage: _mileage!,
        color: _color!,
        transmission: _transmission!,
        fuelType: _fuelType!,
        engineSize: _engineSize,
        description: _description,
        imageUrls: [resolvedImage],
        contactPhone: _contactPhone,
        contactEmail: _contactEmail,
        ownerName: _ownerName,
        dateAdded: DateTime.now(),
        isFavorite: false,
        isUserListing: true, // Tag as user created
      );

      final success = await provider.addCarListing(newListing);
      
      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: AppColors.success,
              content: Text('Listing published successfully!'.tr(context)),
            ),
          );
          // Reset form keys & field states
          _formKey.currentState!.reset();
          setState(() {
            _brand = null;
            _color = null;
            _transmission = null;
            _fuelType = null;
            _imageUrl = '';
          });
          // Redirect to "My Garage" tab (index 4)
          provider.setTabIndex(4);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: AppColors.danger,
              content: Text('Failed to publish listing. Please try again.'.tr(context)),
            ),
          );
        }
      }
    }
  }
}
