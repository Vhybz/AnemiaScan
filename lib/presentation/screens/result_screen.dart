import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/anemia_provider.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  Color _colorForRisk(String risk) {
    switch (risk) {
      case 'Low':
        return Colors.green;
      case 'Moderate':
        return Colors.orange;
      case 'High':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AnemiaProvider>(context, listen: false);
    final result = provider.result;
    return Scaffold(
      appBar: AppBar(title: const Text('Analysis Result')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: result == null
            ? const Center(child: Text('No result'))
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Hemoglobin estimate', style: TextStyle(color: Colors.grey[700])),
                          const SizedBox(height: 8),
                          Text('${result.hemoglobin.toStringAsFixed(1)} g/dL', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 16),
                          Text('Anemia risk', style: TextStyle(color: Colors.grey[700])),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                            decoration: BoxDecoration(color: _colorForRisk(result.risk), borderRadius: BorderRadius.circular(8)),
                            child: Text(result.risk, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text('Disclaimer', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text('This app provides an estimate only and does not replace professional medical diagnosis. Consult a healthcare professional for confirmation.'),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {
                      provider.clearImage();
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    child: const Text('Done'),
                  )
                ],
              ),
      ),
    );
  }
}
