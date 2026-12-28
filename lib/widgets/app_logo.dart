import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class AppLogo extends StatelessWidget {
  final double size;
  const AppLogo({super.key, this.size = 95});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppTheme.cream,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: Icon(Icons.sports_esports_rounded, size: size * 0.6, color: AppTheme.coffee),
    );
  }
}
