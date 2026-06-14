import 'package:flutter/material.dart';
import '../models/car_model.dart';

class AppColors {
  // Brand Palette - Premium Dark & Accent Theme
  static const Color background = Color(0xFF0F172A); // Slate 900
  static const Color surface = Color(0xFF1E293B);    // Slate 800
  static const Color surfaceLight = Color(0xFF334155); // Slate 700
  
  static const Color primary = Color(0xFF6366F1);     // Indigo 500
  static const Color primaryLight = Color(0xFF818CF8); // Indigo 400
  static const Color secondary = Color(0xFF14B8A6);   // Teal 500
  
  static const Color text = Color(0xFFF8FAFC);        // Slate 50
  static const Color textMuted = Color(0xFF94A3B8);   // Slate 400
  
  static const Color danger = Color(0xFFEF4444);      // Red 500
  static const Color warning = Color(0xFFF59E0B);     // Amber 500
  static const Color success = Color(0xFF10B981);     // Emerald 500

  // Gradient definitions
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, Color(0xFF4F46E5)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient premiumDarkGradient = LinearGradient(
    colors: [background, Color(0xFF020617)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

class AppConstants {
  static const List<String> brands = [
    'Tesla',
    'Porsche',
    'BMW',
    'Mercedes-Benz',
    'Audi',
    'Toyota',
    'Ford',
    'Chevrolet',
    'Honda',
    'Nissan',
    'Lexus',
    'Land Rover',
  ];

  static const List<String> colors = [
    'White',
    'Black',
    'Slate Gray',
    'Metallic Silver',
    'Crimson Red',
    'Deep Blue',
    'British Racing Green',
    'Yellow Gold',
    'Bronze',
    'Orange',
  ];

  static const List<String> transmissions = [
    'Automatic',
    'Manual',
    'Dual-Clutch (DCT)',
    'CVT',
  ];

  static const List<String> fuelTypes = [
    'Petrol',
    'Diesel',
    'Electric',
    'Hybrid',
    'Plug-in Hybrid',
  ];

  // Map of brands to some of their popular premium images
  static const Map<String, String> brandImages = {
    'Tesla': 'https://images.unsplash.com/photo-1617788138017-80ad40651399?w=800&auto=format&fit=crop&q=80',
    'Porsche': 'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=800&auto=format&fit=crop&q=80',
    'BMW': 'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=800&auto=format&fit=crop&q=80',
    'Mercedes-Benz': 'https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=800&auto=format&fit=crop&q=80',
    'Audi': 'https://images.unsplash.com/photo-1614162692292-7ac56d7f7f1e?w=800&auto=format&fit=crop&q=80',
    'Toyota': 'https://images.unsplash.com/photo-1616422285623-13ff0162193c?w=800&auto=format&fit=crop&q=80',
    'Ford': 'https://images.unsplash.com/photo-1612462551888-067ed148022d?w=800&auto=format&fit=crop&q=80',
    'Chevrolet': 'https://images.unsplash.com/photo-1552519507-da3b142c6e3d?w=800&auto=format&fit=crop&q=80',
    'Honda': 'https://images.unsplash.com/photo-1605559424843-9e4c228bf1c2?w=800&auto=format&fit=crop&q=80',
    'Lexus': 'https://images.unsplash.com/photo-1616422285623-13ff0162193c?w=800&auto=format&fit=crop&q=80',
    'Land Rover': 'https://images.unsplash.com/photo-1606016159991-dfe4f2746ad5?w=800&auto=format&fit=crop&q=80',
  };

  static final List<CarListing> mockCars = [
    CarListing(
      id: 'mock_1',
      brand: 'Tesla',
      model: 'Model S Plaid',
      year: 2024,
      price: 89990.0,
      mileage: 4500,
      color: 'Deep Blue',
      transmission: 'Automatic',
      fuelType: 'Electric',
      engineSize: '1020 hp Dual Motor',
      description: 'The Tesla Model S Plaid is an exceptionally fast, high-tech luxury sedan. Offering 1,020 horsepower from its tri-motor setup, it achieves 0-60 mph in under 2 seconds. Excellent condition, one owner, fully loaded with Full Self-Driving Capability.',
      imageUrls: [
        'https://images.unsplash.com/photo-1617788138017-80ad40651399?w=800&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1563720223185-11003d516935?w=800&auto=format&fit=crop&q=80',
      ],
      contactPhone: '+1 (555) 019-2831',
      contactEmail: 'seller.tesla@example.com',
      ownerName: 'Elon Davis',
      dateAdded: DateTime.now().subtract(const Duration(days: 3)),
      isFavorite: false,
    ),
    CarListing(
      id: 'mock_2',
      brand: 'Porsche',
      model: '911 Carrera S',
      year: 2023,
      price: 134500.0,
      mileage: 8200,
      color: 'Crimson Red',
      transmission: 'Dual-Clutch (DCT)',
      fuelType: 'Petrol',
      engineSize: '3.0L Twin-Turbo H6',
      description: 'Stunning Porsche 911 Carrera S in Carmine Red. Impeccable condition, low miles, and loaded with options including Sport Chrono Package, PASM Sport Suspension, and Premium Burmester Audio. Serviced strictly at Porsche dealerships.',
      imageUrls: [
        'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=800&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1614162692292-7ac56d7f7f1e?w=800&auto=format&fit=crop&q=80',
      ],
      contactPhone: '+1 (555) 234-9876',
      contactEmail: 'porsche911@example.com',
      ownerName: 'Alexander Kraft',
      dateAdded: DateTime.now().subtract(const Duration(days: 5)),
      isFavorite: true,
    ),
    CarListing(
      id: 'mock_3',
      brand: 'BMW',
      model: 'M4 Competition',
      year: 2024,
      price: 84300.0,
      mileage: 1200,
      color: 'Slate Gray',
      transmission: 'Automatic',
      fuelType: 'Petrol',
      engineSize: '3.0L Twin-Turbo I6',
      description: 'Brand new 2024 BMW M4 Competition Coupe in Brooklyn Grey Metallic. Absolute beast on the road. Features executive package, carbon fiber exterior package, and laserlights. Pure performance and luxury combined.',
      imageUrls: [
        'https://images.unsplash.com/photo-1555215695-3004980ad54e?w=800&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1617814076367-b759c7d7e738?w=800&auto=format&fit=crop&q=80',
      ],
      contactPhone: '+1 (555) 765-4321',
      contactEmail: 'bmw.m4@example.com',
      ownerName: 'Marcus Miller',
      dateAdded: DateTime.now().subtract(const Duration(days: 1)),
      isFavorite: false,
    ),
    CarListing(
      id: 'mock_4',
      brand: 'Audi',
      model: 'R8 V10 Performance',
      year: 2022,
      price: 189900.0,
      mileage: 12500,
      color: 'White',
      transmission: 'Dual-Clutch (DCT)',
      fuelType: 'Petrol',
      engineSize: '5.2L Naturally Aspirated V10',
      description: 'The pinnacle of Audi engineering: the Audi R8 V10 Performance. Featuring a roaring 602 hp V10 engine, Quattro all-wheel drive, and an exhaust note that will give you chills. Ceramic brakes and custom carbon fiber spoiler.',
      imageUrls: [
        'https://images.unsplash.com/photo-1614162692292-7ac56d7f7f1e?w=800&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1603584173870-7f23fdae1b7a?w=800&auto=format&fit=crop&q=80',
      ],
      contactPhone: '+1 (555) 345-6789',
      contactEmail: 'audi.r8@example.com',
      ownerName: 'Sarah Jenkins',
      dateAdded: DateTime.now().subtract(const Duration(days: 8)),
      isFavorite: false,
    ),
    CarListing(
      id: 'mock_5',
      brand: 'Mercedes-Benz',
      model: 'AMG GT 63 S',
      year: 2023,
      price: 149950.0,
      mileage: 9500,
      color: 'Black',
      transmission: 'Automatic',
      fuelType: 'Petrol',
      engineSize: '4.0L Twin-Turbo V8',
      description: 'Mercedes-Benz AMG GT 63 S 4-Door Coupe. Incredible family supercar with 630 horsepower. Finished in Obsidian Black Metallic with black Nappa leather interior. Includes carbon-ceramic brakes and rear-axle steering.',
      imageUrls: [
        'https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=800&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1549399542-7e3f8b79c341?w=800&auto=format&fit=crop&q=80',
      ],
      contactPhone: '+1 (555) 901-2345',
      contactEmail: 'amggt63@example.com',
      ownerName: 'Christian Wolff',
      dateAdded: DateTime.now().subtract(const Duration(days: 12)),
      isFavorite: false,
    ),
    CarListing(
      id: 'mock_6',
      brand: 'Land Rover',
      model: 'Range Rover Sport',
      year: 2023,
      price: 92000.0,
      mileage: 15400,
      color: 'Slate Gray',
      transmission: 'Automatic',
      fuelType: 'Hybrid',
      engineSize: '3.0L Turbo I6 + Electric Motor',
      description: 'Beautiful Range Rover Sport Dynamic SE in Carpathian Gray. Combines robust plug-in hybrid fuel economy with outstanding luxury and legendary off-road capability. Features heated and ventilated massage seats, and Meridian Surround Sound.',
      imageUrls: [
        'https://images.unsplash.com/photo-1606016159991-dfe4f2746ad5?w=800&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1508974239320-0a029497e820?w=800&auto=format&fit=crop&q=80',
      ],
      contactPhone: '+1 (555) 456-7890',
      contactEmail: 'rangerover@example.com',
      ownerName: 'Diana Spencer',
      dateAdded: DateTime.now().subtract(const Duration(days: 6)),
      isFavorite: false,
    ),
    CarListing(
      id: 'mock_7',
      brand: 'Ford',
      model: 'Mustang Shelby GT500',
      year: 2022,
      price: 88500.0,
      mileage: 6200,
      color: 'Crimson Red',
      transmission: 'Dual-Clutch (DCT)',
      fuelType: 'Petrol',
      engineSize: '5.2L Supercharged V8',
      description: 'American Muscle at its absolute best. 760 Horsepower supercharged predator V8. Rapid Red with white stripes. Technology package, carbon fiber instrument panel. This Shelby is clean and loud.',
      imageUrls: [
        'https://images.unsplash.com/photo-1612462551888-067ed148022d?w=800&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1605559424843-9e4c228bf1c2?w=800&auto=format&fit=crop&q=80',
      ],
      contactPhone: '+1 (555) 890-1234',
      contactEmail: 'shelby500@example.com',
      ownerName: 'Carroll Shelby Jr.',
      dateAdded: DateTime.now().subtract(const Duration(days: 10)),
      isFavorite: false,
    ),
    CarListing(
      id: 'mock_8',
      brand: 'Toyota',
      model: 'Supra GR 3.0',
      year: 2023,
      price: 56900.0,
      mileage: 11000,
      color: 'White',
      transmission: 'Manual',
      fuelType: 'Petrol',
      engineSize: '3.0L Turbo I6',
      description: 'Rare 6-speed Manual Toyota Supra GR. Impeccable handling and punchy engine. Absolute driver\'s car. Fitted with premium carbon fiber mirror covers and custom exhaust (stock exhaust also available). Fully serviced with records.',
      imageUrls: [
        'https://images.unsplash.com/photo-1616422285623-13ff0162193c?w=800&auto=format&fit=crop&q=80',
        'https://images.unsplash.com/photo-1542282088-fe8426682b8f?w=800&auto=format&fit=crop&q=80',
      ],
      contactPhone: '+1 (555) 567-8901',
      contactEmail: 'supra@example.com',
      ownerName: 'Takuya Sato',
      dateAdded: DateTime.now().subtract(const Duration(days: 4)),
      isFavorite: false,
    ),
  ];
}
