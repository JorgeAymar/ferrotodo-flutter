
import 'package:ferrotodo_flutter/src/models/category.dart';
import 'package:ferrotodo_flutter/src/services/api_service.dart';
import 'package:ferrotodo_flutter/src/screens/product_list_screen.dart';
import 'package:flutter/material.dart';

/// A StatelessWidget that displays a grid of product categories.
///
/// Users can tap on a category to view a list of products within that category.
class CategoriesScreen extends StatelessWidget {
  CategoriesScreen({super.key});

  /// List of product categories, fetched from [ApiService].
  final List<Category> categories = ApiService.getCategories();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Categorías de Productos'),
      ),
      /// Grid view to display categories.
      /// Each category is represented by a [Card] that can be tapped.
      body: GridView.builder(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.all(10.0),
        itemCount: categories.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10.0,
          mainAxisSpacing: 10.0,
          childAspectRatio: 1.0,
        ),
        itemBuilder: (context, index) {
          return GestureDetector(
            /// Navigates to [ProductListScreen] when a category card is tapped,
            /// passing the selected category.
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductListScreen(category: categories[index]),
                ),
              );
            },
            child: Card(
              elevation: 5,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  /// Displays the category name.
                  Text(
                    categories[index].name,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
