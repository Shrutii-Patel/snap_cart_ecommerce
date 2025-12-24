import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snap_cart/features/shop/screens/brand/brand_products.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/brands/brand_card.dart';
import '../../../../common/widgets/layout/grid_layout.dart';
import '../../../../common/widgets/loader/brands_shimmer.dart';
import '../../../../common/widgets/texts/section_heading.dart';
import '../../../../utils/constants/sizes.dart';
import '../../controllers/brand_controller.dart';

class AllBrandsScreen extends StatelessWidget {
  const AllBrandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final brandController = BrandController.instance;

    return Scaffold(
      appBar: TAppBar(title: Text('Brand'), showBackArrow: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              /// Heading
              TSectionHeading(title: 'Brands' ),
              SizedBox(height: TSizes.spaceBtwItems),

              /// -- Brands
              Obx(
                      (){
                    if(brandController.isLoading.value) return TBrandsShimmer();

                    if(brandController.allBrands.isEmpty) {
                      return Center(
                        child: Text(
                          'No Data Found',
                          style: Theme.of(context).textTheme.bodyMedium!.apply(color: Colors.white),
                        ),
                      );
                    }

                    return TGridLayout(
                        itemCount: brandController.allBrands.length ,
                        mainAxisExtent: 80,
                        itemBuilder: (_, index) {
                          final brand = brandController.allBrands[index];
                          return  TBrandCard(
                            showBorder: true,
                            brand: brand,
                            onTap: () => Get.to(()=> BrandProducts(brand: brand,)),
                          );
                        }
                    );
                  }
              )
            ],
          ),
        ), // Padding
      ), // SingleChildScrollView
    );
  }
}
