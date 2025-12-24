import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:snap_cart/common/widgets/loader/animation_loader.dart';
import 'package:snap_cart/features/shop/controllers/product/favourites_controller.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/icons/t_circular_icon.dart';
import '../../../../common/widgets/layout/grid_layout.dart';
import '../../../../common/widgets/loader/vertical_product_shimmer.dart';
import '../../../../common/widgets/products/product_cards/product_card_vertical.dart';
import '../../../../navigation_menu.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/cloud_helper_functions.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FavouritesController());
    return Scaffold(
        appBar: TAppBar(
            title: Text('Wishlist', style: Theme
                .of(context)
                .textTheme
                .headlineMedium),
            actions: [
              TCircularIcon(icon: Iconsax.add,
                  onPressed: () => Get.offAll(const NavigationMenu())),
            ]
        ),

        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(TSizes.defaultSpace),

            child: Obx(
                ()=> FutureBuilder(
                  future: controller.favoriteProducts(),
                  builder: (context, snapshot) {
                    final emptyWidget = TAnimationLoaderWidget(
                      text: 'Whoops! Wishlist is empty...',
                      animation: TImages.loadingAnimation,
                      showAction: true,
                      actionText: 'Let\'s add some',
                      onActionPressed: () => Get.offAll(() => const NavigationMenu()),
                    );


                    const loader = TVerticalProductShimmer(itemCount: 4);
                    final widget = TCloudHelperFunctions.checkMultiRecordState(
                        snapshot: snapshot,
                        loader: loader,
                        nothingFound: emptyWidget);
                    if (widget != null) return widget;

                    final products = snapshot.data!;
                    return TGridLayout(itemCount: products.length,
                        itemBuilder: (_, index) =>
                            TProductCardVertical(product: products[index],));
                  }
              ),
            ),
          ),
        )
    );
  }
}
