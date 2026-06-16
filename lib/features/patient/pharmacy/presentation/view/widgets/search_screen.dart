import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/features/patient/pharmacy/controller/cart_service.dart';
import 'package:vitala_app/features/patient/pharmacy/controller/search_controller.dart';

class PharmacySearchScreen extends StatefulWidget {
  const PharmacySearchScreen({super.key});

  @override
  State<PharmacySearchScreen> createState() => _PharmacySearchScreenState();
}

class _PharmacySearchScreenState extends State<PharmacySearchScreen> {
  final PharmacySearchController _controller = PharmacySearchController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primarycolor),
          onPressed: () => context.pop(),
        ),
        title: ListenableBuilder(
          listenable: _controller,
          builder: (_, __) => TextField(
            controller: _controller.textController,
            autofocus: true,
            onChanged: _controller.search,
            decoration: InputDecoration(
              hintText: 'Search medicine, masks, vitamins...',
              hintStyle: TextStyle(color: Colors.grey[400], fontSize: 15),
              border: InputBorder.none,
              suffixIcon: _controller.isSearching
                  ? IconButton(
                      icon: const Icon(Icons.close,
                          color: AppColors.primarycolor),
                      onPressed: _controller.clear,
                    )
                  : null,
            ),
            style:
                const TextStyle(fontSize: 16, color: AppColors.primarycolor),
          ),
        ),
        actions: [
          ListenableBuilder(
            listenable: CartService.instance,
            builder: (_, __) {
              final count = CartService.instance.itemCount;
              return Stack(
                children: [
                  IconButton(
                    onPressed: () =>
                        GoRouter.of(context).pushNamed(AppRoutes.cardview),
                    icon: const Icon(Icons.shopping_cart_outlined,
                        color: AppColors.primarycolor),
                  ),
                  if (count > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        width: 17,
                        height: 17,
                        decoration: const BoxDecoration(
                            color: Colors.red, shape: BoxShape.circle),
                        child: Center(
                          child: Text('$count',
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          if (!_controller.isSearching) return _buildSuggestions();
          if (_controller.results.isEmpty) return _buildNoResults();
          return _buildResults();
        },
      ),
    );
  }

  Widget _buildSuggestions() {
    final suggestions = [
      {'icon': Icons.masks, 'label': 'Masks'},
      {'icon': Icons.clean_hands, 'label': 'Handwash'},
      {'icon': Icons.face_retouching_natural, 'label': 'Skin Care'},
      {'icon': Icons.medication, 'label': 'Vitamins'},
      {'icon': Icons.medical_services, 'label': 'Supplies'},
    ];
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Popular Searches',
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[600])),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: suggestions.map((s) {
              return GestureDetector(
                onTap: () {
                  _controller.textController.text = s['label'] as String;
                  _controller.search(s['label'] as String);
                },
                child: Chip(
                  avatar: Icon(s['icon'] as IconData,
                      size: 16, color: AppColors.primarycolor),
                  label: Text(s['label'] as String,
                      style: const TextStyle(
                          color: AppColors.primarycolor, fontSize: 13)),
                  backgroundColor: const Color(0xFFE8EDF5),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  side: BorderSide.none,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildNoResults() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off_rounded, size: 70, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text('No results for "${_controller.query}"',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[600])),
          const SizedBox(height: 8),
          Text('Try a different keyword or request\nthe medicine below.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.grey[400])),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () =>
                GoRouter.of(context).pushNamed(AppRoutes.requestmedicine),
            icon: const Icon(Icons.add_circle_outline),
            label: const Text('Request Medicine'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.blue,
              foregroundColor: Colors.white,
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResults() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
          child: Text(
            '${_controller.results.length} result${_controller.results.length == 1 ? '' : 's'} for "${_controller.query}"',
            style: TextStyle(fontSize: 13, color: Colors.grey[500]),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
            itemCount: _controller.results.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final item = _controller.results[index];
              return _SearchResultCard(
                item: item,
                onTap: () => GoRouter.of(context).pushNamed(
                  AppRoutes.productDetails,
                  extra: {
                    'imageUrl': item['imageUrl'],
                    'productName': item['name'],
                    'productSubtitle': item['subtitle'],
                    'price': item['price'],
                    'rating': item['rating'],
                  },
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
              );
            },
          ),
        ),
      ],
    );
  }
}

class _SearchResultCard extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback onTap;
  final VoidCallback onAddToCart;

  const _SearchResultCard(
      {required this.item,
      required this.onTap,
      required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, 3))
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.horizontal(left: Radius.circular(16)),
              child: Image.network(
                item['imageUrl'] as String,
                width: 90,
                height: 90,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 90,
                  height: 90,
                  color: Colors.grey[100],
                  child: const Icon(Icons.medication,
                      size: 32, color: Colors.grey),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item['name'] as String,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 3),
                    Text(item['subtitle'] as String,
                        style: TextStyle(
                            fontSize: 12, color: Colors.grey[500])),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Text(item['price'] as String,
                            style: const TextStyle(
                                color: AppColors.blue,
                                fontWeight: FontWeight.bold,
                                fontSize: 13)),
                        const Spacer(),
                        const Icon(Icons.star_rounded,
                            size: 13, color: Colors.amber),
                        Text(' ${item['rating']}',
                            style: TextStyle(
                                fontSize: 12, color: Colors.grey[600])),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: GestureDetector(
                onTap: onAddToCart,
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: AppColors.blue,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child:
                      const Icon(Icons.add, color: Colors.white, size: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
