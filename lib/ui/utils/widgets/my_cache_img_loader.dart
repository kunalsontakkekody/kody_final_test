import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/assets.gen.dart';


class MyCacheImgLoader extends StatelessWidget {
  final String imgUrl;
  final double height;
  final double width;
  final bool showProgress;
  final double? borderRadius;

  const MyCacheImgLoader({
    super.key,
    required this.imgUrl,
    required this.height,
    required this.width,
    this.showProgress = false,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius ?? 20.r),
      child: Hero(
        tag: imgUrl,
        child: CachedNetworkImage(
          height: height,
          width: width,
          fit: BoxFit.fill,
          imageUrl: imgUrl,
          errorWidget: (context, url, error) {
            return Assets.img.errorGif.image(
              height: height,
              width: width,
              fit: BoxFit.fill,
            );
          },
          progressIndicatorBuilder: (context, url, progress) {
            if (showProgress) {
              return Center(
                child: CircularProgressIndicator(value: progress.progress),
              );
            }
            return Assets.img.loadingGif.image(
              height: height,
              width: width,
              fit: BoxFit.fill,
            );
          },
        ),
      ),
    );
  }
}
