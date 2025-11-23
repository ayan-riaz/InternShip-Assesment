import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internship_asessment/static data/static_data.dart';
import 'package:internship_asessment/models/item_model.dart';

final searchQueryProvider = StateProvider<String>((ref) => "");

final searchResultsProvider = Provider<List<ItemModel>>((ref) {
  final query = ref.watch(searchQueryProvider);

  if (query.toLowerCase().isEmpty) return [];

  return dummyItems.where((item) {
    return item.title.toLowerCase().contains(query);
  }).toList();
});
