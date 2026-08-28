import 'package:equatable/equatable.dart';

class ProductCategoryModel extends Equatable {
  final String slug;
  final String name;
  final String url;

  const ProductCategoryModel({
    required this.slug,
    required this.name,
    required this.url,
  });

  factory ProductCategoryModel.fromJson(Map<String, dynamic> json) {
    return ProductCategoryModel(
      slug: json['slug'] as String? ?? '',
      name: json['name'] as String? ?? '',
      url: json['url'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'name': name,
      'url': url,
    };
  }

  @override
  List<Object?> get props => [slug, name, url];
}
