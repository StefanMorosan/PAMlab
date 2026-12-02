import 'package:flutter/material.dart';

import '../../core/app_colors.dart';

// Imagine din internet cu fundal cât se încarcă și iconiță la eroare.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage(this.url, {super.key, this.fit = BoxFit.cover});

  final String url;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: fit,
      width: double.infinity,
      height: double.infinity,
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : Container(color: AppColors.surface),
      errorBuilder: (context, error, stackTrace) => Container(
        color: AppColors.surface,
        alignment: Alignment.center,
        child: const Icon(Icons.image_not_supported_outlined,
            color: AppColors.iconGrey),
      ),
    );
  }
}
