import 'package:material_ui/material_ui.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import '../providers/products_provider.dart';
import '../widgets/app_image.dart';
import '../widgets/error_view.dart';

class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductsProvider>();
    final product = provider.selected;

    Widget body;
    if (provider.isLoadingDetails) {
      body = const Center(child: CircularProgressIndicator());
    } else if (provider.hasDetailsError || product == null) {
      body = ErrorView(onRetry: () => provider.loadProduct(provider.selectedId!));
    } else {
      body = ListView(
        padding: const EdgeInsets.all(20),
        children: [
          AppImage(url: product.thumbnail, height: 280),
          const SizedBox(height: 20),
          Text(product.title, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('★ ${product.rating.toStringAsFixed(1)}',
              style: TextStyle(fontSize: 22, color: Theme.of(context).colorScheme.primary)),
          const SizedBox(height: 16),
          Text(product.description, style: const TextStyle(fontSize: 16, height: 1.5)),
        ],
      );
    }

    return Scaffold(appBar: AppBar(title: Text(context.tr('details'))), body: body);
  }
}
