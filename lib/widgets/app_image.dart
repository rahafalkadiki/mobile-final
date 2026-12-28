import 'package:material_ui/material_ui.dart';
class AppImage extends StatelessWidget {
  final String url;
  final double? height;
  const AppImage({super.key, required this.url, this.height});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: double.infinity,
      height: height,
      fit: BoxFit.contain,
      errorBuilder: (_, _, _) => const Center(child: Icon(Icons.sports_esports, size: 60)),
    );
  }
}
