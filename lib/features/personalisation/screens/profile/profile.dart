import 'package:flutter/material.dart';
import 'package:rironi_mini_mart/common/widgets/images/circular_image.dart';
import 'package:rironi_mini_mart/common/widgets/layouts/section_heading.dart';
import 'package:rironi_mini_mart/features/personalisation/screens/profile/widgets/profile_menu.dart';
import 'package:rironi_mini_mart/utils/constants/image_strings.dart';
import 'package:rironi_mini_mart/utils/constants/sizes.dart';

import '../../../../common/widgets/appbar/appbar.dart';
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: const TAppBar(showBackArrow: true, title: Text('Profile')),
    //   Body
      body: SingleChildScrollView(
        child: Padding(
            padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            children: [
              // profile Picture
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    const TCircularImage(image: TImages.user, width: 80,height: 80),
                    TextButton(onPressed: (){}, child: const Text('Change Profile Picture'))
                  ],
                ),
              ),

          //     Details
              const SizedBox(height: TSizes.spaceBtwItems/2),
              const Divider(),
              const SizedBox(height: TSizes.spaceBtwItems),

              // heading Personal info
              const TSectionHeading(title: 'Profile Information', showActionButton: false),
              const SizedBox(height: TSizes.spaceBtwItems),

              TProfileMenu(onPressed: () {}, title: 'Name', value: 'Admin 1',),
              TProfileMenu(onPressed: () {}, title: 'Username', value: 'super Admin 1'),

              const SizedBox(height: TSizes.spaceBtwItems/2),
              const Divider(),
              const SizedBox(height: TSizes.spaceBtwItems),

              // heading Personal details
              const TSectionHeading(title: 'Profile Information', showActionButton: false),
              const SizedBox(height: TSizes.spaceBtwItems),

              TProfileMenu(onPressed: () {}, title: 'User ID', value: '6112812',),
              TProfileMenu(onPressed: () {}, title: 'E-mail', value: 'superadmin@gmail.com'),
              TProfileMenu(onPressed: () {}, title: 'Phone Number', value: '0701951531'),
              TProfileMenu(onPressed: () {}, title: 'Gender', value: 'Male'),
              TProfileMenu(onPressed: () {}, title: 'Date of Birth', value: '06 Nov 2004',),

              const Divider(),
              const SizedBox(height: TSizes.spaceBtwItems),

              Center(
                child: TextButton(
                  onPressed: () {},
                  child: const Text('Close Account', style: TextStyle(color: Colors.red)),
                ),
              )
          ],
        ),
      ),
      ),
    );
  }
}



