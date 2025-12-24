import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';
import 'package:snap_cart/common/widgets/texts/section_heading.dart';
import 'package:snap_cart/features/shop/screens/product_details/widgets/bottom_add_to_cart.dart';
import 'package:snap_cart/features/shop/screens/product_details/widgets/product_attributes.dart';
import 'package:snap_cart/features/shop/screens/product_details/widgets/product_detail_image_slider.dart';
import 'package:snap_cart/features/shop/screens/product_details/widgets/product_meta_data.dart';
import 'package:snap_cart/features/shop/screens/product_details/widgets/rating_share_widget.dart';
import 'package:snap_cart/features/shop/screens/product_reviews/product_reviews.dart';

import '../../../../utils/constants/enums.dart';
import '../../../../utils/constants/sizes.dart';
import '../../models/product_model.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: TBottomAddToCart(product: product,),
        body: SingleChildScrollView(
            child: Column(
                children: [

                  /// 1 - Product Image Slider
                  TProductImageSlider(product: product),

                  /// product details
                  Padding(
                    padding: const EdgeInsets.only(right: TSizes.defaultSpace,
                        left: TSizes.defaultSpace,
                        bottom: TSizes.defaultSpace),
                    child: Column(
                      children: [

                        /// - Rating & Share Button
                        TRatingAndShare(),

                        /// - price, title, stock, brand
                        TProductMetaData(product: product),

                        /// - attributes
                        if(product.productType == ProductType.variable.toString()) TProductAttributes(product: product),
                        if(product.productType == ProductType.variable.toString()) const SizedBox(height: TSizes.spaceBtwSections),

                        /// - Checkout Button
                        SizedBox(width: double.infinity,
                          child: ElevatedButton(
                              onPressed: () {}, child: Text('Checkout')),),
                        const SizedBox(height: TSizes.spaceBtwSections),

                        /// - Description
                        const TSectionHeading(
                            title: 'Description', showActionButton: false),
                        const SizedBox(height: TSizes.spaceBtwItems),
                        ReadMoreText(
                          product.description ?? '',
                          trimLines: 2,
                          trimMode: TrimMode.Line,
                          trimCollapsedText: ' Show more',
                          trimExpandedText: 'Less',
                          moreStyle: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w800),
                          lessStyle: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w800),
                        ),

                        /// -Reviews
                        GestureDetector(
                          onTap: () => Get.to(() => ProductReviewsScreen()), // Navigate on tap
                          child: Column(
                            children: [
                              const Divider(),
                              const SizedBox(height: TSizes.spaceBtwItems),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const TSectionHeading(title: 'Reviews (199)', showActionButton: false),
                                  Icon(Iconsax.arrow_right_3, size: 18),
                                ],
                              ),
                              const SizedBox(height: TSizes.spaceBtwSections),
                            ],
                          ),
                        ),

                      ],
                    ),
                  ),
                ]
            )
        )
    );
  }
}


