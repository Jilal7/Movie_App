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
    const SvgAssetLoader(ImageResource.ICON_SELECTED_HOME),
    const SvgAssetLoader(ImageResource.ICON_SELECTED_FAVOURITE),
    const SvgAssetLoader(ImageResource.ICON_SELECTED_SEARCH),
    const SvgAssetLoader(ImageResource.ICON_SELECTED_GENRES),
    const SvgAssetLoader(ImageResource.ICON_UNSELECTED_HOME),
    const SvgAssetLoader(ImageResource.ICON_UNSELECTED_FAVOURITE),
    const SvgAssetLoader(ImageResource.ICON_UNSELECTED_SEARCH),
    const SvgAssetLoader(ImageResource.ICON_UNSELECTED_GENRES),
    const SvgAssetLoader(ImageResource.ICON_CROSS),
    const SvgAssetLoader(ImageResource.ICON_PLAY),
    const SvgAssetLoader(ImageResource.ICON_RECORDER),
    const SvgAssetLoader(ImageResource.ICON_BACK),
    const SvgAssetLoader(ImageResource.ICON_PLAY),
    const SvgAssetLoader(ImageResource.ICON_KEBAB),
    const SvgAssetLoader(ImageResource.ICON_STAR),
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
