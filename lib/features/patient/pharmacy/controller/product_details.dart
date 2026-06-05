
class ProductDetailsController {
  final String imageUrl;
  final String productName;
  final String productSubtitle;
  final String price;
  final double rating;
  final String dosageInstructions;
  final bool isInStock;

  int quantity = 1;

  ProductDetailsController({
    required this.imageUrl,
    required this.productName,
    required this.productSubtitle,
    required this.price,
    this.rating = 4.8,
    this.dosageInstructions = "• Adults: 1-2 tablets every 4 to 6 hours as required.\n• Do not exceed 8 tablets in 24 hours.",
    this.isInStock = true,
  });

  void increaseQuantity() {
    quantity++;
  }

  void decreaseQuantity() {
    if (quantity > 1) quantity--;
  }

  Future<bool> addToCart() async {
    try {
      // TODO: Connect with your backend / Firebase
      print("Added to cart: $quantity x $productName");
      return true;
    } catch (e) {
      print("Error adding to cart: $e");
      return false;
    }
  }

  Future<bool> requestStock() async {
    try {
      // TODO: Request stock logic
      print("Stock requested for: $productName");
      return true;
    } catch (e) {
      print("Error requesting stock: $e");
      return false;
    }
  }
}