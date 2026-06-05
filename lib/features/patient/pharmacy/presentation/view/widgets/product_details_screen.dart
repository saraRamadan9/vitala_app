import 'package:flutter/material.dart';
import 'package:vitala_app/core/constants/color.dart';
import 'package:vitala_app/core/widgets/custom_buttom.dart';
import 'package:vitala_app/features/patient/pharmacy/controller/product_details.dart';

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
    this.dosageInstructions = "• Adults: 1-2 tablets every 4 to 6 hours as required.\n• Do not exceed 8 tablets in 24 hours.",
    this.isInStock = true,
  });

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  late final ProductDetailsController controller;

  @override
  void initState() {
    super.initState();
    controller = ProductDetailsController(
      imageUrl: widget.imageUrl,
      productName: widget.productName,
      productSubtitle: widget.productSubtitle,
      price: widget.price,
      rating: widget.rating,
      dosageInstructions: widget.dosageInstructions,
      isInStock: widget.isInStock,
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
          "Product Details",
          style: TextStyle(
            color: AppColors.primarycolor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image from API
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                children: [
                  Center(
                    child: Image.network(
                      controller.imageUrl,
                      height: 240,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.image_not_supported,
                        size: 100,
                        color: Colors.grey,
                      ),
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const SizedBox(
                          height: 240,
                          child: Center(child: CircularProgressIndicator()),
                        );
                      },
                    ),
                  ),
                  if (controller.isInStock)
                    const Positioned(
                      top: 12,
                      right: 12,
                      child: Chip(
                        label: Text(
                          "IN STOCK",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        backgroundColor: Color(0xff4CAF50),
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
                  // Product Name & Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          "${controller.productName}\n${controller.productSubtitle}",
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primarycolor,
                          ),
                        ),
                      ),
                      Text(
                        controller.price,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primarycolor,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Rating
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      Text(
                        " ${controller.rating}",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Dosage Instructions
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.info_outline, color: Colors.blue),
                            SizedBox(width: 8),
                            Text(
                              "DOSAGE INSTRUCTIONS",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          controller.dosageInstructions,
                          style: const TextStyle(fontSize: 14, height: 1.5),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Request Stock
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.notifications_none, color: Colors.orange),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            "Low on stock?\nGet notified when we restock.",
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                        TextButton(
                          onPressed: () async {
                            await controller.requestStock();
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text("Stock request sent!")),
                              );
                            }
                          },
                          child: const Text(
                            "Request Stock",
                            style: TextStyle(
                              color: Color(0xff2196F3),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Add to Cart Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: PrimaryButtonWidget(
                      buttontext: "Add to Cart",
                      buttonColor: const Color(0xff2196F3),
                      textcolor: Colors.white,
                      fontsize: 16,
                      onpress: () async {
                        bool success = await controller.addToCart();
                        if (success && mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Added to Cart!"),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      },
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