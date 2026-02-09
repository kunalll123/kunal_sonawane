import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('home_title'.tr),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () => _showLanguageDialog(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'current_location'.tr,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Obx(() {
              if (controller.isLoadingLocation.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.locationError.value.isNotEmpty) {
                return Center(
                  child: Column(
                    children: [
                      Text(
                        controller.locationError.value,
                        style: const TextStyle(color: Colors.red),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: controller.getCurrentLocation,
                        child: Text('getting_location'.tr),
                      ),
                    ],
                  ),
                );
              }

              final position = controller.currentPosition.value;
              if (position == null) {
                return Center(
                  child: ElevatedButton(
                    onPressed: controller.getCurrentLocation,
                    child: Text('getting_location'.tr),
                  ),
                );
              }

              return Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.location_on, color: Colors.blue),
                          const SizedBox(width: 8),
                          Text(
                            'location'.tr,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildLocationInfo(
                        'latitude'.tr,
                        position.latitude.toStringAsFixed(6),
                      ),
                      const SizedBox(height: 8),
                      _buildLocationInfo(
                        'longitude'.tr,
                        position.longitude.toStringAsFixed(6),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: ElevatedButton.icon(
                          onPressed: controller.getCurrentLocation,
                          icon: const Icon(Icons.refresh),
                          label: Text('getting_location'.tr),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationInfo(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        Text(value, style: const TextStyle(fontSize: 16, color: Colors.blue)),
      ],
    );
  }

  void _showLanguageDialog(BuildContext context) {
    final languages = controller.getSupportedLanguages();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('select_language'.tr),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: languages.map((lang) {
            return ListTile(
              title: Text(lang['native']!),
              subtitle: Text(lang['name']!),
              onTap: () {
                controller.changeLanguage(lang['code']!);
                Navigator.of(context).pop();
              },
            );
          }).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('cancel'.tr),
          ),
        ],
      ),
    );
  }
}
