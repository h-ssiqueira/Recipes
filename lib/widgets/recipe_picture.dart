import 'package:material_ui/material_ui.dart';

import '../models/recipe.dart';

/// The picture at the top of a recipe page. Shows a placeholder when the
/// recipe has no picture yet.
class RecipePicture extends StatelessWidget {
  const RecipePicture({
    super.key,
    required this.recipe,
    required this.height,
    required this.placeholderColor,
    required this.iconColor,
  });

  final Recipe recipe;
  final double height;
  final Color placeholderColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final image = recipe.image;
    if (image != null) {
      return Image.asset(
        image,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
      );
    }
    return Container(
      height: height,
      width: double.infinity,
      color: placeholderColor,
      alignment: Alignment.center,
      child: Icon(Icons.restaurant, size: 72, color: iconColor),
    );
  }
}
