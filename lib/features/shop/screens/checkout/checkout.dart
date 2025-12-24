import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snap_cart/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:snap_cart/features/shop/screens/cart/widgets/cart_items.dart';
import 'package:snap_cart/features/shop/screens/checkout/widgets/billing_address_section.dart';
import 'package:snap_cart/features/shop/screens/checkout/widgets/billing_amount_section.dart';
import 'package:snap_cart/features/shop/screens/checkout/widgets/billing_payement_section.dart';
import 'package:snap_cart/utils/popups/loaders.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/products/cart/coupon_widget.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../../../utils/helpers/pricing_calculator.dart';
import '../../controllers/product/cart_controller.dart';
import '../../controllers/product/order_controller.dart';


class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cartController = CartController.instance;
    final subTotal = cartController.totalCartPrice.value;
    final orderController = Get.put(OrderController());
    final totalAmount = TPricingCalculator.calculateTotalPrice(subTotal, 'India');

    final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: TAppBar(
          showBackArrow: true,
          title:
          Text('Order Review', style: Theme
              .of(context)
              .textTheme
              .headlineSmall)),
      body: SingleChildScrollView(
        child: Padding(
            padding:EdgeInsets.all(TSizes.defaultSpace),
            child: Column(
              children: [
                ///-items in cart
                TCartItems(showAddRemoveButtons: false),
                const SizedBox(height:TSizes.spaceBtwSections ),

                ///-coupon text field
                TCouponCode(),
                const SizedBox(height: TSizes.spaceBtwSections),

                ///-billing section
                TRoundedContainer(
                  showBorder: true,
                  padding: EdgeInsets.all(TSizes.md),
                  backgroundColor: dark? TColors.black : TColors.white,
                  child: Column(
                    children: [
                      ///pricing
                      TBillingAmountSection(),
                      const SizedBox(height: TSizes.spaceBtwItems),

                      ///divider
                      const Divider(),
                      const SizedBox(height: TSizes.spaceBtwItems),

                      ///payment methods
                      TBillingPaymentSection(),
                      const SizedBox(height: TSizes.spaceBtwItems),

                      ///address
                      TBillingAddressSection(),

                    ],
                  ),
                )
              ]
            ),
        ),
      ),

      ///checkout button
      bottomNavigationBar: Padding(
        padding:  EdgeInsets.all(TSizes.defaultSpace),
        child: ElevatedButton(
            onPressed: subTotal > 0
            ? () => orderController.processOrder(totalAmount)
            : () => TLoaders.warningSnackBar(title: 'Empty Cart', message: 'Add items to cart in order to proceed'),
            child: Text('Checkout  \$$totalAmount')),
      ),
    );
  }
}

