import 'package:material_ui/material_ui.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({
    super.key,
    required this.isFavorite,
    required this.onToggle,
  });

  final bool isFavorite;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: const Text('المفضلة'),
        subtitle: Text(isFavorite ? 'متضافة للمفضلة' : 'مش في المفضلة'),
        trailing: IconButton(
          tooltip: 'قلّب المفضلة',
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Colors.red : null,
          ),
          onPressed: onToggle,
        ),
      ),
    );
  }
}
