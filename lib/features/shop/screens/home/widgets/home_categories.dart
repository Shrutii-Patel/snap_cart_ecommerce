import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snap_cart/features/shop/screens/sub_category/sub_categories.dart';

import '../../../../../common/widgets/image_text/vertical_image_text.dart';
import '../../../../../common/widgets/loader/category_shimmer.dart';
import '../../../controllers/category_controller.dart';

class THomeCategories extends StatelessWidget {
  const THomeCategories({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final categoryController = Get.put(CategoryController());

    return Obx(() {
      if (categoryController.isLoading.value) return const TCategoryShimmer();

      if (categoryController.featuredCategories.isEmpty) {
        return Center(child: Text('No Data Found!', style: Theme
            .of(context)
            .textTheme
            .bodyMedium!
            .apply(color: Colors.white)));
      }

      return SizedBox(height: 80,
        child: ListView.builder(shrinkWrap: true,
          itemCount: categoryController.featuredCategories.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (_, index) {
            final category = categoryController.featuredCategories[index];
            return TVerticalImageText(
                image: category.image,
                title: category.name,
                isNetworkImage: category.image.startsWith("http"), // Only treat URLs as network images
                onTap: () => Get.to(() =>  SubCategoriesScreen(category: category)));
          },
        ),
      );
    });
  }
}
