import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internship_asessment/models/item_model.dart';
import 'package:internship_asessment/provider/category_provider.dart';
import 'package:internship_asessment/widgets/grid_builder_item.dart';

class GridBuilder extends ConsumerWidget {
  const GridBuilder({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(filteredFinalItemsProvider);

    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.8,
      ),
      itemCount: categories.length,
      itemBuilder: (ctx, index) {
        final item = categories[index];

        return InkWell(
          onTap: () {
            ref.read(selectedCategoryProvider.notifier).state = item.category;
            ref.read(selectedSubCategoryProvider.notifier).state =
                SubCategory.none;

            Navigator.push(context, MaterialPageRoute(builder: (ctx) {
              return GridBuilderItem(category: item.category);
            })).then((_) {
              ref.read(selectedSubCategoryProvider.notifier).state =
                  SubCategory.none;
              ref.read(selectedCategoryProvider.notifier).state =
                  item.category;
            });
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.shopping_bag, size: 50, color: Colors.blue),
                  const SizedBox(height: 10),
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
