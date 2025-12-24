import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:snap_cart/features/personalization/screens/profile/widgets/change_name.dart';
import 'package:snap_cart/features/personalization/screens/profile/widgets/profile_menu.dart';
import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/images/t_circular_image.dart';
import '../../../../common/widgets/loader/shimmer_loader.dart';
import '../../../../common/widgets/texts/section_heading.dart';
import '../../../../utils/constants/image_strings.dart';
import '../../../../utils/constants/sizes.dart';
import '../../controllers/user_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;
    return Scaffold(
        appBar: const TAppBar(showBackArrow: true, title: Text('Profile')),

        /// -- Body
        body: SingleChildScrollView(
            child: Padding(
                padding: const EdgeInsets.all(TSizes.defaultSpace),
                child: Column(children: [
                  /// Profile Picture
                  SizedBox(
                    width: double.infinity,
                    child: Column(children: [
                       Obx(
                        (){
                           final networkImage = controller.user.value.profilePicture;
                           final image = networkImage.isNotEmpty ? networkImage : TImages.user;
                           return controller.imageUploading.value
                               ? const TShimmerLoader(width: 80, height: 80, radius: 80)
                               : TCircularImage(
                                 image: image , width: 80, height: 80, isNetworkImage: networkImage.isNotEmpty);
                           }),
                      TextButton(
                          onPressed: ()=> controller.uploadUserProfilePicture(),
                          child: const Text('Change Profile Picture')),
                    ]
                    ),
                  ),

                  /// Details
                  const SizedBox(height: TSizes.spaceBtwItems / 2),
                  const Divider(),
                  const SizedBox(height: TSizes.spaceBtwItems),

                  /// heading profile info
                  const TSectionHeading(title: 'profile Information', showActionButton: false),
                  const SizedBox(height: TSizes.spaceBtwItems),

                  TProfileMenu(onPressed: ()=> Get.to(() => const ChangeName()), title: 'Name', value: controller.user.value.fullName),
                  TProfileMenu(onPressed: (){}, title: 'Username', value: controller.user.value.username),


                  const SizedBox(height: TSizes.spaceBtwItems ),
                  const Divider(),
                  const SizedBox(height: TSizes.spaceBtwItems),

                  /// heading personal info
                  const TSectionHeading(title: 'Personal Information', showActionButton: false),
                  const SizedBox(height: TSizes.spaceBtwItems),

                  TProfileMenu(onPressed: () {} , title: 'User ID', value: controller.user.value.id, icon: Iconsax.copy),
                  TProfileMenu(onPressed: (){}, title: 'E-mail', value: controller.user.value.email),
                  TProfileMenu(onPressed: (){}, title: 'Phone Number', value: controller.user.value.phoneNumber),
                  TProfileMenu(onPressed: (){}, title: 'Gender', value: 'female'),
                  TProfileMenu(onPressed: (){}, title: 'Date of Birth', value: '03-02-2003'),
                  const Divider(),
                  const SizedBox(height: TSizes.spaceBtwItems),

                  Center (
                    child: TextButton (onPressed: () => controller.deleteAccountWarningPopup(),
                    child: const Text('Close Account',
                        style: TextStyle(color: Colors.red)),
                  ),
                ),

                ]))));
  }
}
