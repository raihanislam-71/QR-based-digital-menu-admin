import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/app_colors.dart';
import '../../../core/config/app_text_styles.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../controllers/banner_controller.dart';
import '../models/banner_model.dart';
import '../widgets/banner_grid_item.dart';

class BannerView extends GetView<BannerController> {
  const BannerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Banner Screen', style: AppTextStyles.appBarTitleWhite),
        foregroundColor: AppColors.black,
        backgroundColor: AppColors.orangeAppBar,
      ),
      backgroundColor: AppColors.scaffoldBg,
      body: ResponsiveHelper.centeredBody(
        context: context,
        maxWidth: 1100,
        child: Stack(
          children: [
            StreamBuilder<QuerySnapshot>(
              stream: controller.bannersStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text(snapshot.error.toString()));
                }
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final docs = snapshot.data!.docs;
                if (docs.isEmpty) {
                  return const Center(child: Text('No Upload Banner'));
                }

                return GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: ResponsiveHelper.gridCrossAxisCount(context),
                    childAspectRatio: 1,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                  ),
                  padding: const EdgeInsets.all(8),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final banner = BannerModel.fromFirestore(docs[index]);
                    return BannerGridItem(
                      banner: banner,
                      onTap: () => Get.toNamed(
                        AppRoutes.bannerPreview,
                        arguments: banner.url,
                      ),
                      onLongPress: () => AppConfirmDialog.show(
                        title: 'delete file',
                        content: 'Are you sure you want to delete?',
                        onConfirm: () => controller.deleteBanner(
                          banner.docId,
                          banner.publicId,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            Positioned(
              bottom: 80,
              right: 20,
              child: FloatingActionButton(
                foregroundColor: AppColors.white,
                backgroundColor: AppColors.orangeFab,
                onPressed: controller.pickAndOpenUpload,
                child: const Icon(Icons.add),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
