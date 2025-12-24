import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snap_cart/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:snap_cart/features/shop/screens/checkout/checkout.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/loader/animation_loader.dart';
import '../../../../navigation_menu.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../controllers/product/cart_controller.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = CartController.instance;
    return Scaffold(
      appBar: TAppBar(
          showBackArrow: true,
          title:
          Text('Cart', style: Theme
              .of(context)
              .textTheme
              .headlineSmall)),
      body: Obx(
              () {

            /// Nothing Found Widget
            final emptyWidget = TAnimationLoaderWidget(
              text: 'Whoops! Cart is EMPTY.',
              animation: TImages.loadingAnimation,
              showAction: true,
              actionText: 'Let\'s fill it',
              onActionPressed: () => Get.off(() => const NavigationMenu()),
            );

            if (controller.cartItems.isEmpty) {
              return emptyWidget;
            } else {
              return SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(TSizes.defaultSpace),

                  ///-items in cart
                  child: TCartItems(),
                ),
              );
            }
          }
      ),

      ///checkout button
      bottomNavigationBar:
      controller.cartItems.isEmpty
        ? const SizedBox()
        :Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: ElevatedButton(
            onPressed: () => Get.to(() => const CheckoutScreen()),
            child: Obx(() =>
                Text('Checkout  \$${controller.totalCartPrice.value}'))),
      ),
    );
  }
}
