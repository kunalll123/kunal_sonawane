import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MediaViewerService extends GetxService {
  Future<MediaViewerService> init() async {
    return this;
  }

  /// Show image viewer dialog
  void showImageViewer({
    required BuildContext context,
    required String imageUrl,
    String? title,
    String? description,
    bool barrierDismissible = true,
  }) {
    showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => Dialog(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (title != null)
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            InteractiveViewer(
              child: Image.network(
                imageUrl,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(Icons.error, color: Colors.red, size: 48),
                  );
                },
              ),
            ),
            if (description != null)
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(description),
              ),
            ButtonBar(
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text('close'.tr),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Show full screen image viewer
  void showFullScreenImageViewer({
    required BuildContext context,
    required String imageUrl,
    String? title,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: Text(title ?? 'image_viewer'.tr),
            backgroundColor: Colors.black,
          ),
          backgroundColor: Colors.black,
          body: Center(
            child: InteractiveViewer(
              child: Image.network(
                imageUrl,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(Icons.error, color: Colors.red, size: 64),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Show video player (placeholder for future implementation)
  void showVideoPlayer({
    required BuildContext context,
    required String videoUrl,
    String? title,
  }) {
    // TODO: Implement video player using video_player package
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title ?? 'video_player'.tr),
        content: const Text('Video player not implemented yet'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('close'.tr),
          ),
        ],
      ),
    );
  }

  /// Show document viewer (placeholder for future implementation)
  void showDocumentViewer({
    required BuildContext context,
    required String documentUrl,
    String? title,
  }) {
    // TODO: Implement document viewer
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title ?? 'document_viewer'.tr),
        content: const Text('Document viewer not implemented yet'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('close'.tr),
          ),
        ],
      ),
    );
  }
}
