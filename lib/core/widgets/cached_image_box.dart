import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../config/app_colors.dart';

class CachedImageBox extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final IconData fallbackIcon;
  final double fallbackIconSize;

  const CachedImageBox({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.fallbackIcon = Icons.broken_image,
    this.fallbackIconSize = 40,
  });

  Widget _placeholder() => Container(
        width: width,
        height: height,
        color: AppColors.placeholderBg,
      );

  Widget _errorWidget() => Container(
        width: width,
        height: height,
        color: AppColors.placeholderBg,
        child: Icon(
          fallbackIcon,
          size: fallbackIconSize,
          color: AppColors.grey,
        ),
      );

  @override
  Widget build(BuildContext context) {
    if (imageUrl.trim().isEmpty) {
      return _errorWidget();
    }

    if (kIsWeb) {
      return Image.network(
        imageUrl,
        width: width,
        height: height,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return _placeholder();
        },
        errorBuilder: (context, error, stackTrace) => _errorWidget(),
      );
    }

    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: BoxFit.cover,
      fadeInDuration: Duration.zero,
      fadeOutDuration: Duration.zero,
      placeholder: (context, url) => _placeholder(),
      errorWidget: (context, url, error) => _errorWidget(),
    );
  }
}
