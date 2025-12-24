import 'package:flutter/material.dart';
import 'package:snap_cart/common/widgets/appbar/appbar.dart';
import 'package:snap_cart/features/shop/screens/product_reviews/widgets/rating_progress_indicator.dart';
import 'package:snap_cart/features/shop/screens/product_reviews/widgets/user_review_card.dart';

import '../../../../common/widgets/products/rating/rating_indicator.dart';
import '../../../../utils/constants/sizes.dart';

class ProductReviewsScreen extends StatelessWidget {
  const ProductReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      ///- appbar
      appBar: TAppBar(title: Text('Reviews and Rating'), showBackArrow: true),

      ///- body
      body: SingleChildScrollView(
        child: Padding(
            padding: const EdgeInsets.all(TSizes.defaultSpace),
            child: Column (
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Ratings and reviews are verified and are from people who use the same type of device that you use."),
                  const SizedBox(height: TSizes.spaceBtwItems),

                  /// Overall Product Ratings
                  TOverallProductRating(),
                  TRatingBarIndicator(rating: 3.5),
                  Text('12,616', style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: TSizes.spaceBtwSections),

                  /// user reviews list
                  Column(children:[ TUserReviewCard(),
                  TUserReviewCard(),
                  TUserReviewCard(),
                  TUserReviewCard(),
           ]
                  )
            ]
        ),
      ),
      )
    );
  }
}

