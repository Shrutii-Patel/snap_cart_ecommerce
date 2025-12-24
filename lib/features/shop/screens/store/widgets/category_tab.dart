import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snap_cart/common/widgets/layout/grid_layout.dart';
import 'package:snap_cart/common/widgets/products/product_cards/product_card_vertical.dart';
import 'package:snap_cart/common/widgets/texts/section_heading.dart';
import 'package:snap_cart/features/shop/models/category_model.dart';
import 'package:snap_cart/features/shop/screens/all_products/all_products.dart';
import 'package:snap_cart/features/shop/screens/store/widgets/category_brands.dart';

import '../../../../../common/widgets/loader/vertical_product_shimmer.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/cloud_helper_functions.dart';
import '../../../controllers/category_controller.dart';

class  TCategoryTab extends StatelessWidget {
  const TCategoryTab ({super.key, required this.category });

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    final controller = CategoryController.instance;
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(children: [

            ///-- Brands
            CategoryBrands(category: category),

            const SizedBox(height: TSizes.spaceBtwItems),

            ///---products
            FutureBuilder(
              future: controller.getCategoryProducts(categoryId: category.id),
              builder: (context, snapshot) {

                /// Helper Function: Handle Loader, No Record, OR ERROR Message
                final response = TCloudHelperFunctions.checkMultiRecordState(snapshot: snapshot, loader: const TVerticalProductShimmer());
                if (response != null) return response;

                /// Record Found!
                final products = snapshot.data!;

                return Column(
                  children: [
                    TSectionHeading(title: 'You might also like',
                        onPressed: () => Get.to(AllProducts(
                          title: category.name,
                          futureMethod: controller.getCategoryProducts(categoryId: category.id, limit: -1),
                        ))),
                    const SizedBox(height: TSizes.spaceBtwItems),
                    TGridLayout(itemCount: products.length, itemBuilder: (_, index) =>  TProductCardVertical(product: products[index])),
                  ],
                );
              }
            ),
          ],
          ),
      ),
    ]
    );
  }
}
