import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/app_colors.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/utils/responsive_helper.dart';
import '../controllers/profile_controller.dart';
import '../widgets/profile_menu_tile.dart';

class ProfileView extends GetView<ProfileController> {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile', style: AppTextStyles.appBarTitle),
        centerTitle: true,
        backgroundColor: AppColors.scaffoldBg,
      ),
      backgroundColor: AppColors.scaffoldBg,
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 70),
        child: ElevatedButton(
          onPressed: controller.signOut,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryBlueDark,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout, color: AppColors.white, size: 22),
              SizedBox(width: 8),
              Text('Signout', style: AppTextStyles.buttonWhite),
            ],
          ),
        ),
      ),
      body: ResponsiveHelper.centeredBody(
        context: context,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Center(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 150,
                      height: 150,
                      decoration: BoxDecoration(
                        color: AppColors.avatarBg,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.white, width: 3),
                        boxShadow: const [
                          BoxShadow(
                            color: AppColors.grey,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Icon(Icons.person, size: 100),
                    ),
                    Positioned(
                      bottom: 6,
                      right: 8,
                      child: Container(
                        width: 35,
                        height: 35,
                        decoration: const BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.camera_alt,
                            size: 20,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Text('Raihan Islam', style: AppTextStyles.sectionTitle),
              const SizedBox(height: 4),
              Text(
                'raihanislam778571@gmail.com',
                style: TextStyle(fontSize: 14, color: AppColors.darkGreyText),
              ),
              const SizedBox(height: 30),
              ...['Coupon Add', 'Order History', 'QR Generator', 'Help Center']
                  .map(
                    (title) => ProfileMenuTile(
                      title: title,
                      onTap: () => controller.handleMenuTap(title),
                    ),
                  ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
