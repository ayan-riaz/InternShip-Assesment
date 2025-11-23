

import 'package:internship_asessment/models/item_category_model.dart';

enum SubCategory {
  breakfast,
  freshMilk,
  cereal,
  breads,
  meat,
  fruits,
  vegetables,
  beautyMakeup,
  beautySkin,
  none,
}

class ItemModel {
  ItemModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.price,
    required this.category,
    required this.subCategory,
  });

  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final double price;
  final Categories category;
  final SubCategory subCategory;
}
