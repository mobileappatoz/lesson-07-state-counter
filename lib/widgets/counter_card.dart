import 'package:material_ui/material_ui.dart';

/// الشكل الخارجي للعداد. الحالة نفسها مش هنا، هي في الأب (lifting state up).
class CounterCard extends StatelessWidget {
  const CounterCard({super.key, required this.counter, required this.onAdd});

  final int counter;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('$counter', style: const TextStyle(fontSize: 48)),
            FloatingActionButton(
              onPressed: onAdd,
              tooltip: 'زوّد واحد',
              child: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
