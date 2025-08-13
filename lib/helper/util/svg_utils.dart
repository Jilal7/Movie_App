import 'package:flutter_svg/flutter_svg.dart';

import '../constant/images_resource.dart';

class SvgUtils {
  static List<SvgAssetLoader> svgAssets = [
    const SvgAssetLoader(ImageResource.ICON_EMAIL),
    const SvgAssetLoader(ImageResource.ICON_EYE),
    const SvgAssetLoader(ImageResource.ICON_USERNAME),
    const SvgAssetLoader(ImageResource.ICON_LOCK),
    const SvgAssetLoader(ImageResource.ICON_GOOGLE),
    const SvgAssetLoader(ImageResource.ICON_FACEBOOK),
    const SvgAssetLoader(ImageResource.ICON_APPLE),
  ];

  static Future<void> preCacheSVGs() async {
    for (var icons in svgAssets) {
      await svg.cache.putIfAbsent(
        icons.cacheKey(null),
        () => icons.loadBytes(null),
      );
    }
  }
}
