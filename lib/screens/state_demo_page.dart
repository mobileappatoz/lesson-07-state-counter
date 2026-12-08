import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../widgets/counter_card.dart';
import '../widgets/favorite_button.dart';
import '../widgets/lifted_counter.dart';
import '../widgets/loading_panel.dart';

class StateDemoPage extends StatefulWidget {
  const StateDemoPage({super.key});

  @override
  State<StateDemoPage> createState() => _StateDemoPageState();
}

class _StateDemoPageState extends State<StateDemoPage> {
  // الحالة بتتحفظ في كلاس الـ State، مش في الـ StatefulWidget نفسه
  int counter = 0;
  bool isFavorite = false;
  bool isLoading = false;
  bool hasData = false;
  int seconds = 0;

  late final TextEditingController controller;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
    timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() => seconds++),
    );
  }

  void increment() => setState(() => counter++);

  void toggleFavorite() => setState(() => isFavorite = !isFavorite);

  Future<void> loadData() async {
    setState(() => isLoading = true);
    // الـ await بره setState، وبعدها بنتأكد إن الشاشة لسه موجودة
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() {
      isLoading = false;
      hasData = true;
    });
  }

  @override
  void dispose() {
    controller.dispose();
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الحالة و setState')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            CounterCard(counter: counter, onAdd: increment),
            const SizedBox(height: 16),
            FavoriteButton(isFavorite: isFavorite, onToggle: toggleFavorite),
            const SizedBox(height: 16),
            LoadingPanel(
              isLoading: isLoading,
              hasData: hasData,
              onLoad: loadData,
            ),
            const SizedBox(height: 16),
            const LiftedCounter(),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: 'اكتب حاجة',
                helperText: 'TextEditingController من initState',
              ),
            ),
            const SizedBox(height: 8),
            Text('العداد بيعد: $seconds ثانية'),
          ],
        ),
      ),
    );
  }
}
