import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:sss/Providers/productProvider.dart';
import 'package:sss/Screens/homeScreen/productWidgets/product_tile.dart';

class ProductWidgets extends ConsumerWidget {
  const ProductWidgets({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productsProvider);
    return productsAsync.when(
      data: (products) {
        return StaggeredGrid.count(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          children: List.generate(products.length, (index) {
            final product = products[index];
            return StaggeredGridTile.fit(
              crossAxisCellCount: index == 2 ? 2 : 1,
              child: ProductTils().productTile(
                product.image,
                product.price,
                product.name,
              ),
            );
          }),
        );
      },

      loading: () => const Center(child: CircularProgressIndicator()),

      error: (e, _) => Center(child: Text(e.toString())),
    );
  }
}
