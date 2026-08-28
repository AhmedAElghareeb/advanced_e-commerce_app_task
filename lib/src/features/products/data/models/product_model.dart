import 'package:equatable/equatable.dart';

class ProductModel extends Equatable {
  final int id;
  final String title;
  final String description;
  final double price;
  final String thumbnail;
  final List<String> images;
  final double rating;
  final String category;

  const ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.thumbnail,
    required this.images,
    required this.rating,
    required this.category,
  });

  ProductModel copyWith({
    int? id,
    String? title,
    String? description,
    double? price,
    String? thumbnail,
    List<String>? images,
    double? rating,
    String? category,
  }) {
    return ProductModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      thumbnail: thumbnail ?? this.thumbnail,
      images: images ?? this.images,
      rating: rating ?? this.rating,
      category: category ?? this.category,
    );
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final rawPrice = json['price'];
    final double parsedPrice = rawPrice is num ? rawPrice.toDouble() : 0.0;

    final rawRating = json['rating'];
    final double parsedRating = rawRating is num ? rawRating.toDouble() : 0.0;

    return ProductModel(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: parsedPrice,
      thumbnail: json['thumbnail'] as String? ?? '',
      images: (json['images'] as List?)?.map((e) => e as String).toList() ?? [],
      rating: parsedRating,
      category: json['category'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'thumbnail': thumbnail,
      'images': images,
      'rating': rating,
      'category': category,
    };
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        price,
        thumbnail,
        images,
        rating,
        category,
      ];
}
