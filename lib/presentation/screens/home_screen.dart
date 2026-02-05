import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../providers/anemia_provider.dart';
import 'preview_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AnemiaProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: const Text('AnemiaScan'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 12),
            const Text(
              'This app does not replace professional medical diagnosis.',
              style: TextStyle(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.remove_red_eye, size: 96, color: Colors.grey),
                      const SizedBox(height: 12),
                      const Text('Analyze conjunctiva images for anemia', style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () async {
                final ok = await provider.requestPermissions();
                if (!context.mounted) return;
                if (!ok) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Camera permission denied')));
                  return;
                }
                await provider.pickImage(ImageSource.camera);
                if (!context.mounted) return;
                if (provider.imageBytes != null) {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const PreviewScreen()));
                }
              },
              icon: const Icon(Icons.camera_alt),
              label: const Text('Capture Eye Image'),
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () async {
                final ok = await provider.requestPermissions();
                if (!context.mounted) return;
                if (!ok) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Storage permission denied')));
                  return;
                }
                await provider.pickImage(ImageSource.gallery);
                if (!context.mounted) return;
                if (provider.imageBytes != null) {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const PreviewScreen()));
                }
              },
              icon: const Icon(Icons.photo_library),
              label: const Text('Upload Eye Image'),
              style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14)),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
