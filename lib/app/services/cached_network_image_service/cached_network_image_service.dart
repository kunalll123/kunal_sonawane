import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CachedNetworkImageService extends GetxService {
  Future<CachedNetworkImageService> init() async {
    return this;
  }

  /// Create a cached network image widget with default configurations
  Widget buildCachedNetworkImage({
    required String imageUrl,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    BorderRadius? borderRadius,
    Widget? placeholder,
    Widget? errorWidget,
    Duration? fadeInDuration,
    Duration? fadeOutDuration,
    bool useOldImageOnUrlChange = false,
    Color? color,
    BlendMode? colorBlendMode,
    Alignment alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    FilterQuality filterQuality = FilterQuality.low,
    bool matchTextDirection = false,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    bool gaplessPlayback = false,
  }) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
      fadeInDuration: fadeInDuration ?? const Duration(milliseconds: 300),
      fadeOutDuration: fadeOutDuration ?? const Duration(milliseconds: 300),
      useOldImageOnUrlChange: useOldImageOnUrlChange,
      color: color,
      colorBlendMode: colorBlendMode,
      alignment: alignment,
      repeat: repeat,
      filterQuality: filterQuality,
      matchTextDirection: matchTextDirection,
      placeholder: (context, url) {
        return placeholder ??
            Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: borderRadius,
              ),
              child: const Center(child: CircularProgressIndicator()),
            );
      },
      errorWidget: (context, url, error) {
        return errorWidget ??
            Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: borderRadius,
              ),
              child: const Center(child: Icon(Icons.error, color: Colors.red)),
            );
      },
    );
  }

  /// Create a cached network image with rounded corners
  Widget buildRoundedCachedNetworkImage({
    required String imageUrl,
    double? width,
    double? height,
    double borderRadius = 8.0,
    BoxFit fit = BoxFit.cover,
    Widget? placeholder,
    Widget? errorWidget,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: buildCachedNetworkImage(
        imageUrl: imageUrl,
        width: width,
        height: height,
        fit: fit,
        borderRadius: BorderRadius.circular(borderRadius),
        placeholder: placeholder,
        errorWidget: errorWidget,
      ),
    );
  }

  /// Create a cached network image with circle shape
  Widget buildCircularCachedNetworkImage({
    required String imageUrl,
    double? radius,
    Widget? placeholder,
    Widget? errorWidget,
  }) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: Colors.grey[300],
      child: ClipOval(
        child: buildCachedNetworkImage(
          imageUrl: imageUrl,
          width: radius != null ? radius * 2 : null,
          height: radius != null ? radius * 2 : null,
          fit: BoxFit.cover,
          placeholder:
              placeholder ??
              Container(
                width: radius != null ? radius * 2 : null,
                height: radius != null ? radius * 2 : null,
                color: Colors.grey[300],
                child: const Center(child: CircularProgressIndicator()),
              ),
          errorWidget:
              errorWidget ??
              Container(
                width: radius != null ? radius * 2 : null,
                height: radius != null ? radius * 2 : null,
                color: Colors.grey[300],
                child: const Center(
                  child: Icon(Icons.person, color: Colors.grey),
                ),
              ),
        ),
      ),
    );
  }

  /// Preload images for better performance
  void preloadImages(List<String> imageUrls) {
    for (final url in imageUrls) {
      precacheImage(NetworkImage(url), Get.context!);
    }
  }

  /// Clear cache for specific image
  void clearCacheForImage(String imageUrl) {
    CachedNetworkImage.evictFromCache(imageUrl);
  }

  /// Clear all cached images
  void clearAllCache() {
    CachedNetworkImage.evictFromCache('');
  }

  /// Get cache size (approximate)
  Future<String> getCacheSize() async {
    // Note: cached_network_image doesn't provide direct cache size API
    // This is a placeholder for future implementation
    return 'Cache size not available';
  }
}
