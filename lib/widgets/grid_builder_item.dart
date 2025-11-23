import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internship_asessment/main.dart';
import 'package:internship_asessment/models/item_category_model.dart';
import 'package:internship_asessment/models/item_model.dart';
import 'package:internship_asessment/provider/category_provider.dart';
import 'package:internship_asessment/screens/items_details_screen.dart';
import 'package:internship_asessment/static%20data/static_data.dart';

class GridBuilderItem extends ConsumerWidget {
  const GridBuilderItem({super.key, required this.category});
  final Categories category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.read(selectedCategoryProvider.notifier).state = category;

    final items = ref.watch(filteredFinalItemsProvider);
    final selectedSub = ref.watch(selectedSubCategoryProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedSub == SubCategory.none
              ? category.name.toUpperCase()
              : selectedSub.name.toUpperCase(),
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 55,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: _buildSubCategoryButtons(ref),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: items.length,
              itemBuilder: (ctx, index) {
                final item = items[index];

                return InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(15),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 100,
                          width: 100,
                          child:
                              Image.network(item.imageUrl, fit: BoxFit.cover),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          item.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text("Rs ${item.price}"),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(context,
                                MaterialPageRoute(builder: (ctx) {
                              return ItemsDetailsScreen(items: item,);
                            }));
                          },
                          style: ElevatedButton.styleFrom(
                            fixedSize: const Size(150, 20),
                            foregroundColor: Colors.white,
                            backgroundColor: maincolor,
                          ),
                          child: const Text('Add to cart'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildSubCategoryButtons(WidgetRef ref) {
    final selectedCat = ref.watch(selectedCategoryProvider);

    List<SubCategory> list = [];

    if (selectedCat == Categories.grocery) {
      list = grocerySubcategories;
    } else if (selectedCat == Categories.beauty) {
      list = beautySubcategories;
    }

    return [
      _subButton(ref, SubCategory.none, "All"),
      ...list.map((sub) => _subButton(ref, sub, sub.name)),
    ];
  }

  Widget _subButton(WidgetRef ref, SubCategory sub, String label) {
    final selected = ref.watch(selectedSubCategoryProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: ChoiceChip(
        label: Text(label),
        selected: selected == sub,
        onSelected: (_) {
          ref.read(selectedSubCategoryProvider.notifier).state = sub;
        },
      ),
    );
  }
}
