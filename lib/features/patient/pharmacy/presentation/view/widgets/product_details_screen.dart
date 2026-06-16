import 'package:flutter/material.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';
import 'package:vitala_app/features/patient/pharmacy/controller/cart_service.dart';
import 'package:vitala_app/features/patient/pharmacy/controller/notification_service.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/routing/app_routes.dart';

class ProductDetailsScreen extends StatefulWidget {
  final String imageUrl;
  final String productName;
  final String productSubtitle;
  final String price;
  final double rating;
  final String dosageInstructions;
  final bool isInStock;

  const ProductDetailsScreen({
    super.key,
    required this.imageUrl,
    required this.productName,
    required this.productSubtitle,
    required this.price,
    this.rating = 4.8,
    this.dosageInstructions =
        "• Adults: 1-2 tablets every 4 to 6 hours as required.\n• Do not exceed 8 tablets in 24 hours.",
    this.isInStock = true,
  });

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int _quantity = 1;
  bool _notifyLoading = false;

  bool get _notifyRequested =>
      NotificationService.instance.isRequested(widget.productName);

  void _increase() => setState(() => _quantity++);
  void _decrease() {
    if (_quantity > 1) setState(() => _quantity--);
  }

  Future<void> _addToCart() async {
    for (int i = 0; i < _quantity; i++) {
      CartService.instance.addProduct({
        'name': widget.productName,
        'subtitle': widget.productSubtitle,
        'price': widget.price,
        'imageUrl': widget.imageUrl,
      });
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            '$_quantity × ${widget.productName} added to cart'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) GoRouter.of(context).pushNamed(AppRoutes.cardview);
  }

  Future<void> _requestNotification() async {
    setState(() => _notifyLoading = true);
    final ok = await NotificationService.instance.requestNotification(
      medicineName: widget.productName,
      context: context,
    );
    setState(() => _notifyLoading = false);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok
            ? "You'll be notified when ${widget.productName} is available!"
            : "Failed to register notification. Try again."),
        backgroundColor: ok ? const Color(0xff2196F3) : Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F7FB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: AppColors.primarycolor),
        title: const Text(
          'Product Details',
          style: TextStyle(
              color: AppColors.primarycolor, fontWeight: FontWeight.bold),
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
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Product Image ────────────────────────────────────────────
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16)),
              child: Stack(
                children: [
                  Center(
                    child: Image.network(
                      widget.imageUrl,
                      height: 220,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(
                          Icons.image_not_supported,
                          size: 80,
                          color: Colors.grey),
                      loadingBuilder: (_, child, progress) {
                        if (progress == null) return child;
                        return const SizedBox(
                            height: 220,
                            child: Center(
                                child: CircularProgressIndicator()));
                      },
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Chip(
                      label: Text(
                        widget.isInStock ? 'IN STOCK' : 'OUT OF STOCK',
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold),
                      ),
                      backgroundColor: widget.isInStock
                          ? const Color(0xff4CAF50)
                          : Colors.red,
                      padding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Name & Price ─────────────────────────────────────
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.productName,
                              style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primarycolor),
                            ),
                            Text(
                              widget.productSubtitle,
                              style: TextStyle(
                                  fontSize: 14, color: Colors.grey[500]),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            widget.price,
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primarycolor),
                          ),
                          Row(
                            children: [
                              const Icon(Icons.star,
                                  color: Colors.amber, size: 16),
                              Text(' ${widget.rating}',
                                  style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ── Quantity picker ──────────────────────────────────
                  Row(
                    children: [
                      const Text('Quantity:',
                          style: TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w600)),
                      const SizedBox(width: 16),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: const [
                            BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: Offset(0, 2))
                          ],
                        ),
                        child: Row(
                          children: [
                            _QtyBtn(icon: Icons.remove, onTap: _decrease),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: Text(
                                '$_quantity',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16),
                              ),
                            ),
                            _QtyBtn(icon: Icons.add, onTap: _increase),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ── Dosage ───────────────────────────────────────────
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.info_outline, color: Colors.blue),
                            SizedBox(width: 8),
                            Text('DOSAGE INSTRUCTIONS',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(widget.dosageInstructions,
                            style: const TextStyle(
                                fontSize: 14, height: 1.5)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── Notify Me when available ─────────────────────────
                  if (!widget.isInStock || true) // always show the option
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12)),
                      child: Row(
                        children: [
                          Icon(
                            _notifyRequested
                                ? Icons.notifications_active
                                : Icons.notifications_none,
                            color: _notifyRequested
                                ? const Color(0xff2196F3)
                                : Colors.orange,
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Notify Me When Available',
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  "We'll send you a push notification\nwhen this medicine is restocked.",
                                  style: TextStyle(
                                      fontSize: 12, color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          _notifyRequested
                              ? const Chip(
                                  label: Text('Registered',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12)),
                                  backgroundColor: Color(0xff2196F3),
                                  padding: EdgeInsets.zero,
                                )
                              : _notifyLoading
                                  ? const SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: CircularProgressIndicator(
                                          strokeWidth: 2))
                                  : ElevatedButton(
                                      onPressed: _requestNotification,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xff2196F3),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14, vertical: 8),
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(10)),
                                      ),
                                      child: const Text('Notify Me',
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 13)),
                                    ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 28),

                  // ── Add to Cart ──────────────────────────────────────
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: PrimaryButtonWidget(
                      buttontext: 'Add $_quantity to Cart  •  '
                          '${(double.tryParse(widget.price.replaceAll(RegExp(r"[^0-9.]"), "")) ?? 0) * _quantity} EGP',
                      buttonColor: const Color(0xff2196F3),
                      textcolor: Colors.white,
                      fontsize: 15,
                      onpress: _addToCart,
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QtyBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _QtyBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Icon(icon, size: 18),
      ),
    );
  }
}
