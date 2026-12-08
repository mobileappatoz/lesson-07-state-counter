import 'package:material_ui/material_ui.dart';

class LoadingPanel extends StatelessWidget {
  const LoadingPanel({
    super.key,
    required this.isLoading,
    required this.hasData,
    required this.onLoad,
  });

  final bool isLoading;
  final bool hasData;
  final VoidCallback onLoad;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('حالة التحميل'),
            const SizedBox(height: 12),
            if (isLoading)
              const Center(child: CircularProgressIndicator())
            else if (hasData)
              const Text('البيانات وصلت ✓')
            else
              ElevatedButton(
                onPressed: onLoad,
                child: const Text('هات البيانات'),
              ),
          ],
        ),
      ),
    );
  }
}
