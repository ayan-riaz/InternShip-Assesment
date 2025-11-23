import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internship_asessment/models/item_category_model.dart';
import 'package:internship_asessment/pageview_builder.dart';
import 'package:internship_asessment/provider/category_provider.dart';
import 'package:internship_asessment/widgets/drawer_widget.dart';
import 'package:internship_asessment/widgets/grid_builder.dart';



class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCategory = ref.watch(selectedCategoryProvider);

    return Scaffold(
      appBar: AppBar(
      ),
      drawer: const DrawerWidget(),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const PageviewBuilder(),
            const SizedBox(height: 15),
            const Row(
              children: [
                Text(
                  "Categories",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                )
              ],
            ),

            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Container(
                padding:const EdgeInsets.symmetric(horizontal: 6),
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.black)
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: Categories.values.map((cat) {
                    final isSelected = selectedCategory == cat;
              
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(30),
                        onTap: () {
                          ref.read(selectedCategoryProvider.notifier).state = cat;
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          decoration: BoxDecoration(
                            color:
                                isSelected ? Colors.blue : Colors.transparent,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            cat.name[0].toUpperCase() + cat.name.substring(1),
                            style: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            const SizedBox(height: 15),
            const Expanded(child: GridBuilder()),
          ],
        ),
      ),
    );
  }
}