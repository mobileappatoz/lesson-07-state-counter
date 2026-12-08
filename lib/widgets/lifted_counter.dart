import 'package:material_ui/material_ui.dart';

import 'lifted_child.dart';

/// الأب بيحتفظ بالقيمة، والاتنين بيقروا نفس الرقم: lifting state up.
class LiftedCounter extends StatefulWidget {
  const LiftedCounter({super.key});

  @override
  State<LiftedCounter> createState() => _LiftedCounterState();
}

class _LiftedCounterState extends State<LiftedCounter> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('lifting state up: الأب بيحتفظ بالقيمة'),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                LiftedChild(label: 'القيمة: $count'),
                LiftedChild(
                  label: 'زوّد',
                  onTap: () => setState(() => count++),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
