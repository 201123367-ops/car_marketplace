import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/car_model.dart';
import '../services/db_service.dart';

class MarketplaceProvider extends ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  static const String _keyLocale = 'car_marketplace_locale';

  List<CarListing> _allCars = [];
  bool _isLoading = false;
  int _currentTabIndex = 0;
  String _currentLocaleCode = 'en';

  // Filter States
  String _searchQuery = '';
  String? _selectedBrand;
  String? _selectedColor;
  String? _selectedTransmission;
  String? _selectedFuelType;
  double _minPrice = 0;
  double _maxPrice = 250000;
  int _minYear = 2000;
  int _maxYear = 2026;

  // Getters
  List<CarListing> get allCars => _allCars;
  bool get isLoading => _isLoading;
  int get currentTabIndex => _currentTabIndex;
  String get currentLocaleCode => _currentLocaleCode;
  Locale get currentLocale => Locale(_currentLocaleCode);

  String get searchQuery => _searchQuery;
  String? get selectedBrand => _selectedBrand;
  String? get selectedColor => _selectedColor;
  String? get selectedTransmission => _selectedTransmission;
  String? get selectedFuelType => _selectedFuelType;
  double get minPrice => _minPrice;
  double get maxPrice => _maxPrice;
  int get minYear => _minYear;
  int get maxYear => _maxYear;

  // Returns list of unique brands present in current inventory
  List<String> get availableBrands {
    final brands = _allCars.map((c) => c.brand).toSet().toList();
    brands.sort();
    return brands;
  }

  // Returns favorites list
  List<CarListing> get favoriteCars => _allCars.where((car) => car.isFavorite).toList();

  // Returns listings created by current user
  List<CarListing> get userCars => _allCars.where((car) => car.isUserListing).toList();

  // Filtered list of cars based on active criteria
  List<CarListing> get filteredCars {
    return _allCars.where((car) {
      // 1. Search Query (Matches brand, model, or description)
      if (_searchQuery.isNotEmpty) {
        final query = _searchQuery.toLowerCase();
        final brandMatch = car.brand.toLowerCase().contains(query);
        final modelMatch = car.model.toLowerCase().contains(query);
        final descMatch = car.description.toLowerCase().contains(query);
        if (!brandMatch && !modelMatch && !descMatch) {
          return false;
        }
      }

      // 2. Brand Filter
      if (_selectedBrand != null && car.brand != _selectedBrand) {
        return false;
      }

      // 3. Color Filter
      if (_selectedColor != null && car.color != _selectedColor) {
        return false;
      }

      // 4. Transmission Filter
      if (_selectedTransmission != null && car.transmission != _selectedTransmission) {
        return false;
      }

      // 5. Fuel Type Filter
      if (_selectedFuelType != null && car.fuelType != _selectedFuelType) {
        return false;
      }

      // 6. Price Range Filter
      if (car.price < _minPrice || car.price > _maxPrice) {
        return false;
      }

      // 7. Year Range Filter
      if (car.year < _minYear || car.year > _maxYear) {
        return false;
      }

      return true;
    }).toList();
  }

  // Initialize and load listings
  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      _currentLocaleCode = prefs.getString(_keyLocale) ?? 'en';
    } catch (e) {
      print('Error loading locale: $e');
    }

    _allCars = await _dbService.loadListings();
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> setLocale(String localeCode) async {
    if (_currentLocaleCode != localeCode) {
      _currentLocaleCode = localeCode;
      notifyListeners();
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_keyLocale, localeCode);
      } catch (e) {
        print('Error saving locale: $e');
      }
    }
  }

  void setTabIndex(int index) {
    _currentTabIndex = index;
    notifyListeners();
  }

  // Setters for Filters (Triggers update)
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedBrand(String? brand) {
    _selectedBrand = brand;
    notifyListeners();
  }

  void setSelectedColor(String? color) {
    _selectedColor = color;
    notifyListeners();
  }

  void setSelectedTransmission(String? transmission) {
    _selectedTransmission = transmission;
    notifyListeners();
  }

  void setSelectedFuelType(String? fuelType) {
    _selectedFuelType = fuelType;
    notifyListeners();
  }

  void setPriceRange(double min, double max) {
    _minPrice = min;
    _maxPrice = max;
    notifyListeners();
  }

  void setYearRange(int min, int max) {
    _minYear = min;
    _maxYear = max;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedBrand = null;
    _selectedColor = null;
    _selectedTransmission = null;
    _selectedFuelType = null;
    _minPrice = 0;
    _maxPrice = 250000;
    _minYear = 2000;
    _maxYear = 2026;
    notifyListeners();
  }

  // Database Actions
  Future<void> toggleFavorite(String id) async {
    final index = _allCars.indexWhere((car) => car.id == id);
    if (index != -1) {
      final updatedCar = _allCars[index].copyWith(
        isFavorite: !_allCars[index].isFavorite,
      );
      _allCars[index] = updatedCar;
      notifyListeners();
      await _dbService.updateListing(updatedCar);
    }
  }

  Future<bool> addCarListing(CarListing newCar) async {
    _isLoading = true;
    notifyListeners();

    final success = await _dbService.addListing(newCar);
    if (success) {
      _allCars.insert(0, newCar);
    }

    _isLoading = false;
    notifyListeners();
    return success;
  }

  Future<bool> deleteCarListing(String id) async {
    _isLoading = true;
    notifyListeners();

    final success = await _dbService.deleteListing(id);
    if (success) {
      _allCars.removeWhere((car) => car.id == id);
    }

    _isLoading = false;
    notifyListeners();
    return success;
  }
}
