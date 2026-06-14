import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/car_model.dart';
import '../core/constants.dart';

class DatabaseService {
  static const String _keyCars = 'car_marketplace_listings';

  // Load all car listings from persistent storage
  Future<List<CarListing>> loadListings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? carsJson = prefs.getString(_keyCars);

      if (carsJson == null || carsJson.isEmpty) {
        // First launch: Seed the database with our premium mock listings
        await saveListings(AppConstants.mockCars);
        return AppConstants.mockCars;
      }

      final List<dynamic> decodedList = jsonDecode(carsJson) as List<dynamic>;
      return decodedList
          .map((item) => CarListing.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Error loading listings from database: $e');
      // Return mock cars as a fallback on error
      return AppConstants.mockCars;
    }
  }

  // Save the entire list of car listings to persistent storage
  Future<bool> saveListings(List<CarListing> listings) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String encodedList = jsonEncode(
        listings.map((car) => car.toJson()).toList(),
      );
      return await prefs.setString(_keyCars, encodedList);
    } catch (e) {
      print('Error saving listings to database: $e');
      return false;
    }
  }

  // Add a new listing to persistent storage
  Future<bool> addListing(CarListing newCar) async {
    final listings = await loadListings();
    listings.insert(0, newCar); // Add new listing at the top
    return await saveListings(listings);
  }

  // Delete a listing from persistent storage by ID
  Future<bool> deleteListing(String id) async {
    final listings = await loadListings();
    listings.removeWhere((car) => car.id == id);
    return await saveListings(listings);
  }

  // Update a listing (e.g. toggling favorite, editing specs)
  Future<bool> updateListing(CarListing updatedCar) async {
    final listings = await loadListings();
    final index = listings.indexWhere((car) => car.id == updatedCar.id);
    if (index != -1) {
      listings[index] = updatedCar;
      return await saveListings(listings);
    }
    return false;
  }
}
