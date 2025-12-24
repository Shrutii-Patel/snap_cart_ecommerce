import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snap_cart/features/shop/screens/all_products/all_products.dart';
import 'package:snap_cart/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:snap_cart/features/shop/screens/home/widgets/home_categories.dart';
import 'package:snap_cart/features/shop/screens/home/widgets/promo_slider.dart';
import '../../../../common/widgets/custom_shapes/containers/primary_header_container.dart';
import '../../../../common/widgets/custom_shapes/containers/search_container.dart';
import '../../../../common/widgets/layout/grid_layout.dart';
import '../../../../common/widgets/loader/vertical_product_shimmer.dart';
import '../../../../common/widgets/products/product_cards/product_card_vertical.dart';
import '../../../../common/widgets/texts/section_heading.dart';
import '../../../../utils/constants/sizes.dart';
import '../../controllers/product/product_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductController());
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ///header

            TPrimaryHeaderContainer(
              child: Column(
                children: [
                  ///appbar
                  THomeAppBar(),
                  SizedBox(height: TSizes.spaceBtwSections),

                  ///searchbar
                  TSearchContainer(
                    text: 'Search in store',
                  ),
                  SizedBox(height: TSizes.spaceBtwSections),

                  ///categories
                  Padding(
                    padding: EdgeInsets.only(left: TSizes.defaultSpace),
                    child: Column(
                      children: [
                        ///heading
                        TSectionHeading(
                            title: 'Popular categories',
                            showActionButton: false,
                            textColor: Colors.white),
                        SizedBox(height: TSizes.spaceBtwItems),

                        ///categories
                        THomeCategories(),
                      ],
                    ),
                  ),
                  SizedBox(height: TSizes.spaceBtwSections),

                ],
              ),
            ),

            ///body
            Padding(
                padding: EdgeInsets.all(TSizes.defaultSpace),
                child: Column(
                  children: [
                    /// promo slider
                    TPromoSlider(),
                    SizedBox(height: TSizes.spaceBtwSections),

                    ///heading
                    TSectionHeading(title: 'Popular Products', onPressed: () => Get.to(()=>  AllProducts(
                      title: 'Popular Products',
                      futureMethod: controller.fetchAllFeaturedProducts(),
                    ))),
                    SizedBox(height: TSizes.spaceBtwSections),


                    ///popular products
                    Obx((){
                      if(controller.isLoading.value) return const TVerticalProductShimmer();

                      if(controller.featuredProducts.isEmpty){
                        return Center(child: Text('No Data Found', style: Theme.of(context).textTheme.bodyMedium));
                      }
                      return TGridLayout(itemCount: controller.featuredProducts.length,
                          itemBuilder: (_, index)=>  TProductCardVertical(product: controller.featuredProducts[index]));
                    })
                  ],
                ))
          ],
        ),
      ),
    );
  }
}
