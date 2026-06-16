import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/features/patient/pharmacy/controller/cart_service.dart';
import 'package:vitala_app/features/patient/pharmacy/controller/product_catalog.dart';
import 'package:vitala_app/features/patient/pharmacy/presentation/view/widgets/daily_essentials.dart.dart';

class DailyEssentialsView extends StatelessWidget {
  DailyEssentialsView({super.key});

  // Take the first 4 products from the catalog as daily essentials
  final List<Map<String, dynamic>> essentials =
      ProductCatalog.all.take(4).toList();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Daily Essentials',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 215,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: essentials.length,
            itemBuilder: (context, index) {
              final item = essentials[index];
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: EssentialsCard(
                  imageUrl: item['imageUrl'] as String,
                  name: item['name'] as String,
                  subtitle: item['subtitle'] as String,
                  price: item['price'] as String,
                  rating: (item['rating'] as num).toDouble(),
                  onTap: () => GoRouter.of(context).pushNamed(
                    AppRoutes.productDetails,
                    extra: ProductCatalog.toRouteExtra(item),
                  ),
                  onAddToCart: () {
                    CartService.instance.addProduct(item);
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(SnackBar(
                        content: Text('${item['name']} added to cart'),
                        backgroundColor: Colors.green,
                        duration: const Duration(seconds: 1),
                        behavior: SnackBarBehavior.floating,
                      ));
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
