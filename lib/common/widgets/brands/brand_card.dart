import 'package:flutter/material.dart';
import 'package:snap_cart/features/shop/models/brand_model.dart';

import '../../../../../common/widgets/custom_shapes/containers/rounded_container.dart';
import '../../../../../common/widgets/images/t_circular_image.dart';
import '../../../../../common/widgets/texts/t_brand_title_text_with_verified_icon.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/enums.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class TBrandCard extends StatelessWidget {
  const TBrandCard({
    super.key,
    this.onTap,
    required this.showBorder, required this.brand,
  });

  final BrandModel brand;
  final bool showBorder;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = THelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: () => onTap,
      child: TRoundedContainer(
          padding: const EdgeInsets.all(TSizes.sm),
          showBorder: showBorder,
          backgroundColor: Colors.transparent,
          child: Row(
              children: [

                /// -- Icon
                Flexible(
                  child: TCircularImage(
                    image: brand.image,
                    isNetworkImage: true && (brand.image.startsWith("http") || brand.image.startsWith("https") || brand.image.startsWith("assets")),
                    backgroundColor: Colors.transparent,
                    overlayColor:
                        isDark
                        ? TColors.white
                        : TColors.black,
                  ),
                ),
                const SizedBox(width: TSizes.spaceBtwItems / 2),

                ///text
                Expanded(
                  child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TBrandTitleWithVerifiedIcon(
                            title: brand.name,
                            brandTextSize: TextSizes.large),

                      ]
                  ),
                )
              ]
          )
      ),
    );
  }
}
