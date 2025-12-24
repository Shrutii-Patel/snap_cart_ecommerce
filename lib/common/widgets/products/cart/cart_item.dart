import 'package:flutter/material.dart';
import 'package:snap_cart/features/shop/models/cart_item_model.dart';

import '../../../../features/shop/screens/product_details/widgets/product_title_text.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/helpers/helper_functions.dart';
import '../../images/t_rounded_image.dart';
import '../../texts/t_brand_title_text_with_verified_icon.dart';

class TCartItem extends StatelessWidget {
  const TCartItem({
    super.key, required this.cartItem,
  });

  final CartItemModel cartItem;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        /// Image
        TRoundedImage(
          imageUrl: cartItem.image ?? '',
          width: 60,
          height: 60,
          isNetworkImage: cartItem.image!.startsWith("http") || cartItem.image!.startsWith("https") || cartItem.image!.startsWith("assets") ,
          padding: const EdgeInsets.all(TSizes.sm),
          backgroundColor:
          THelperFunctions.isDarkMode(context)
              ? TColors.darkerGrey
              : TColors.light,
        ),
        const SizedBox(width: TSizes.spaceBtwItems),

        /// Title, Price, & Size
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TBrandTitleWithVerifiedIcon(title: cartItem.brandName ?? ''),
              Flexible(
                  child: TProductTitleText(title: cartItem.title, maxLines: 1)),

              /// Attributes
              Text.rich(TextSpan(
                  children: (cartItem.selectedVariation ?? {})
                      .entries
                      .map(
                        (e) =>
                        TextSpan(children: [
                          TextSpan(text: ' ${e.key} ', style: Theme
                              .of(context)
                              .textTheme
                              .bodySmall),
                          TextSpan(text: '${e.value} ', style: Theme
                              .of(context)
                              .textTheme
                              .bodyLarge),
                        ],
                        ),
                  ).toList()
              ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
