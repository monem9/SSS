import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sss/Providers/brandsProvider.dart';
import 'package:sss/Screens/homeScreen/brandsWidgets/brands_tile.dart';

class BrandsWidget extends ConsumerWidget {
  const BrandsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brandsAsync = ref.watch(brandsProvider);
    return brandsAsync.when(
      data: (brands) {
        return ListView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: brands.length,
          itemBuilder: (BuildContext context, int index) {
            final brand = brands[index];
            return BrandsTile().brandsItem(
              brand.image,
              brand.name,
              brand.description,
            );
          },
        );
      },

      loading: () => const Center(child: CircularProgressIndicator()),

      error: (e, _) => Center(child: Text(e.toString())),
    );
  }
}
