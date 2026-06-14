class CarListing {
  final String id;
  final String brand;
  final String model;
  final int year;
  final double price;
  final int mileage;
  final String color;
  final String transmission;
  final String fuelType;
  final String engineSize;
  final String description;
  final List<String> imageUrls;
  final String contactPhone;
  final String contactEmail;
  final String ownerName;
  final DateTime dateAdded;
  final bool isFavorite;
  final bool isUserListing;

  CarListing({
    required this.id,
    required this.brand,
    required this.model,
    required this.year,
    required this.price,
    required this.mileage,
    required this.color,
    required this.transmission,
    required this.fuelType,
    required this.engineSize,
    required this.description,
    required this.imageUrls,
    required this.contactPhone,
    required this.contactEmail,
    required this.ownerName,
    required this.dateAdded,
    this.isFavorite = false,
    this.isUserListing = false,
  });

  CarListing copyWith({
    String? id,
    String? brand,
    String? model,
    int? year,
    double? price,
    int? mileage,
    String? color,
    String? transmission,
    String? fuelType,
    String? engineSize,
    String? description,
    List<String>? imageUrls,
    String? contactPhone,
    String? contactEmail,
    String? ownerName,
    DateTime? dateAdded,
    bool? isFavorite,
    bool? isUserListing,
  }) {
    return CarListing(
      id: id ?? this.id,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      year: year ?? this.year,
      price: price ?? this.price,
      mileage: mileage ?? this.mileage,
      color: color ?? this.color,
      transmission: transmission ?? this.transmission,
      fuelType: fuelType ?? this.fuelType,
      engineSize: engineSize ?? this.engineSize,
      description: description ?? this.description,
      imageUrls: imageUrls ?? this.imageUrls,
      contactPhone: contactPhone ?? this.contactPhone,
      contactEmail: contactEmail ?? this.contactEmail,
      ownerName: ownerName ?? this.ownerName,
      dateAdded: dateAdded ?? this.dateAdded,
      isFavorite: isFavorite ?? this.isFavorite,
      isUserListing: isUserListing ?? this.isUserListing,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'brand': brand,
      'model': model,
      'year': year,
      'price': price,
      'mileage': mileage,
      'color': color,
      'transmission': transmission,
      'fuelType': fuelType,
      'engineSize': engineSize,
      'description': description,
      'imageUrls': imageUrls,
      'contactPhone': contactPhone,
      'contactEmail': contactEmail,
      'ownerName': ownerName,
      'dateAdded': dateAdded.toIso8601String(),
      'isFavorite': isFavorite,
      'isUserListing': isUserListing,
    };
  }

  factory CarListing.fromJson(Map<String, dynamic> json) {
    return CarListing(
      id: json['id'] as String,
      brand: json['brand'] as String,
      model: json['model'] as String,
      year: json['year'] as int,
      price: (json['price'] as num).toDouble(),
      mileage: json['mileage'] as int,
      color: json['color'] as String,
      transmission: json['transmission'] as String,
      fuelType: json['fuelType'] as String,
      engineSize: json['engineSize'] as String,
      description: json['description'] as String,
      imageUrls: List<String>.from(json['imageUrls'] as List),
      contactPhone: json['contactPhone'] as String,
      contactEmail: json['contactEmail'] as String,
      ownerName: json['ownerName'] as String,
      dateAdded: DateTime.parse(json['dateAdded'] as String),
      isFavorite: json['isFavorite'] as bool? ?? false,
      isUserListing: json['isUserListing'] as bool? ?? false,
    );
  }
}
