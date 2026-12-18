import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/config/app_colors.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/widgets/app_confirm_dialog.dart';
import '../../../core/widgets/app_custom_bar.dart';
import '../../../core/widgets/app_primary_fab.dart';
import '../controllers/banner_controller.dart';
import '../models/banner_model.dart';
import '../widgets/banner_grid_item.dart';

class BannerView extends GetView<BannerController> {
  const BannerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppCustomBar(
        title: 'Banner Screen',
        leadingIcon: Icons.photo_library_rounded,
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
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  padding: const EdgeInsets.all(10),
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
              bottom: 85,
              right: 20,
              child: AppPrimaryFab(
                onPressed: controller.pickAndOpenUpload,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
