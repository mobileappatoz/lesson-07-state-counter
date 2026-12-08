import 'package:material_ui/material_ui.dart';

/// ولد بيقرا القيمة من الأب، ولو عنده onTap بيبلّغ الأب بالتغيير.
class LiftedChild extends StatelessWidget {
  const LiftedChild({super.key, required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      child: Text(label),
    );
  }
}
