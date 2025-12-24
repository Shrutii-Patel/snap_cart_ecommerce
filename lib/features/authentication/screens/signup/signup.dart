import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:snap_cart/common/widgets/login_signup/form_divider.dart';
import 'package:snap_cart/common/widgets/login_signup/social_buttons.dart';
import 'package:snap_cart/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:snap_cart/utils/constants/text_strings.dart';
import '../../../../utils/constants/sizes.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ///title
            Text(TTexts.signUpTitle,
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: TSizes.spaceBtwSections),

            ///form
            const TSignupForm(),
            const SizedBox(height: TSizes.spaceBtwSections),

            ///divider
            TFormDivider(dividerText: TTexts.orSignUpWith.capitalize!),
            const SizedBox(width: TSizes.spaceBtwSections),
            const SizedBox(height: TSizes.spaceBtwInputFields),


            ///social buttons
            const TSocialButtons(),

          ],
        ),
      ),
    );
  }
}

