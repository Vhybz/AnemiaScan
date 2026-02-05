import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/anemia_provider.dart';
import 'result_screen.dart';

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AnemiaProvider>(context);
    final bytes = provider.imageBytes;
    return Scaffold(
      appBar: AppBar(title: const Text('Preview Image')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            if (bytes != null)
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(bytes, fit: BoxFit.contain, width: double.infinity),
                ),
              )
            else
              const Expanded(child: Center(child: Text('No image'))),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      provider.clearImage();
                      Navigator.pop(context);
                    },
                    child: const Text('Retake / Change'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: provider.loading
                        ? null
                        : () async {
                            await provider.analyze();
                            if (!context.mounted) return;
                            if (provider.result != null) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(builder: (_) => const ResultScreen()),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Analysis failed')));
                            }
                          },
                    child: provider.loading
                        ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Text('Analyze'),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
