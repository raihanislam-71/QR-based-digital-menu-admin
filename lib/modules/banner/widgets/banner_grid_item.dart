import 'package:flutter/material.dart';
import '../../../core/config/app_colors.dart';
import '../../../core/widgets/cached_image_box.dart';
import '../models/banner_model.dart';

class BannerGridItem extends StatelessWidget {
  final BannerModel banner;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const BannerGridItem({
    super.key,
    required this.banner,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        color: AppColors.lightGreyBg,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: CachedImageBox(
                imageUrl: banner.url,
                width: double.infinity,
                height: double.infinity,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      banner.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
