import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internship_asessment/models/item_category_model.dart';
import 'package:internship_asessment/models/item_model.dart';
import 'package:internship_asessment/static%20data/static_data.dart';

final selectedCategoryProvider = StateProvider<Categories>((ref) {
  return Categories.all;
});

final selectedSubCategoryProvider = StateProvider<SubCategory>((ref) {
  return SubCategory.none;
});

final filteredItemsByCategoryProvider = Provider<List<ItemModel>>((ref) {
  final selectedCategory = ref.watch(selectedCategoryProvider);

  if (selectedCategory == Categories.all) {
    return dummyItems;
  }

  return dummyItems
      .where((item) => item.category == selectedCategory)
      .toList();
});

final filteredFinalItemsProvider = Provider<List<ItemModel>>((ref) {
  final selectedSub = ref.watch(selectedSubCategoryProvider);
  final categoryItems = ref.watch(filteredItemsByCategoryProvider);

  if (selectedSub == SubCategory.none) {
    return categoryItems;
  }

  return categoryItems
      .where((item) => item.subCategory == selectedSub)
      .toList();
});

