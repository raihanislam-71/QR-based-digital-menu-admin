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
        decoration: BoxDecoration(
          color: AppColors.couponLightCardBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.couponLightCardBorder),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(13),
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
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        banner.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppColors.couponTitleDark,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
