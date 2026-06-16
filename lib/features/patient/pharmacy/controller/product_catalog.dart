/// Central product catalog shared across categories, search, and home.
class ProductCatalog {
  ProductCatalog._();

  static const List<Map<String, dynamic>> all = [
    // ── Masks ────────────────────────────────────────────────────────────────
    {
      'name': 'Surgical Face Mask',
      'subtitle': '50 Pieces · Type II',
      'price': '35.00 EGP',
      'rating': 4.5,
      'category': 'Masks',
      'imageUrl':
          'https://t4.ftcdn.net/jpg/03/19/70/89/360_F_319708990_eoiQtXcfhpKaK9i55JyxiZItpb6qLY9p.jpg',
      'dosageInstructions':
          '• Wear over nose and mouth.\n• Discard after single use.\n• Do not touch the front of the mask while wearing.',
      'isInStock': true,
    },
    {
      'name': 'N95 Respirator',
      'subtitle': '10 Pieces · FFP2',
      'price': '75.00 EGP',
      'rating': 4.8,
      'category': 'Masks',
      'imageUrl':
          'https://wellbefore.com/cdn/shop/files/N951-20pcs-Black_2200x1600.webp?v=1764948724',
      'dosageInstructions':
          '• Perform a seal check each time before use.\n• Replace when breathing becomes difficult or mask is soiled.\n• Not suitable for children.',
      'isInStock': true,
    },
    {
      'name': 'Kids Face Mask',
      'subtitle': '20 Pieces · Colored',
      'price': '25.00 EGP',
      'rating': 4.3,
      'category': 'Masks',
      'imageUrl':
          'https://media.cntraveler.com/photos/615337fa8accb5d458a6ad23/4:3/w_2248,h_1686,c_limit/Best%20Face%20Masks%20for%20Kids-2021_NEW_00-Lede.jpg',
      'dosageInstructions':
          '• Designed for children aged 3–12.\n• Supervise child while wearing.\n• Discard after single use.',
      'isInStock': true,
    },

    // ── Handwash ─────────────────────────────────────────────────────────────
    {
      'name': 'Liquid Handwash',
      'subtitle': '400ml · Antibacterial',
      'price': '18.00 EGP',
      'rating': 4.5,
      'category': 'Handwash',
      'imageUrl':
          'https://encrypted-tbn0.gstatic.com/shopping?q=tbn:ANd9GcTHU7-F1vSDE4EhZ9CppQgV1Zb9a4gA9J2_r3DuWIrDozgbc6wxY8SPS7xB9u-1lAd5c4QE0H2p4FKvfXk51C2VxjgOtIKh8NoXZ32cEIbyJ1V2WH3MF197IHWIKOJmgKZNxqC_rl4&usqp=CAc',
      'dosageInstructions':
          '• Apply a small amount to wet hands.\n• Lather for at least 20 seconds.\n• Rinse thoroughly with water.',
      'isInStock': true,
    },
    {
      'name': 'Hand Sanitizer Gel',
      'subtitle': '500ml · 70% Alcohol',
      'price': '25.00 EGP',
      'rating': 4.7,
      'category': 'Handwash',
      'imageUrl':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSitYMq5mEN7mtUpcPTrwWqwcshpfV8cB4ePg&s',
      'dosageInstructions':
          '• Apply enough to cover all hand surfaces.\n• Rub hands until dry (about 20 seconds).\n• Keep away from eyes and mouth.',
      'isInStock': true,
    },
    {
      'name': 'Foam Hand Soap',
      'subtitle': '300ml · Moisturising',
      'price': '22.00 EGP',
      'rating': 4.4,
      'category': 'Handwash',
      'imageUrl':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvctaOZTkMdKXrWQ_X6pGl4s6rX4z65XdR9Q&s',
      'dosageInstructions':
          '• Pump foam onto wet hands.\n• Massage gently for 20 seconds.\n• Rinse and dry.',
      'isInStock': false,
    },

    // ── Skin Care ─────────────────────────────────────────────────────────────
    {
      'name': 'Moisturizing Cream',
      'subtitle': '100ml · Deep Hydration',
      'price': '55.00 EGP',
      'rating': 4.6,
      'category': 'Skin Care',
      'imageUrl':
          'https://m.media-amazon.com/images/I/51pm1PYQKiL._AC_SX679_.jpg',
      'dosageInstructions':
          '• Apply to clean, dry skin.\n• Use morning and night.\n• Avoid contact with eyes.',
      'isInStock': true,
    },
    {
      'name': 'Sunscreen SPF 50',
      'subtitle': '150ml · UVA & UVB',
      'price': '95.00 EGP',
      'rating': 4.7,
      'category': 'Skin Care',
      'imageUrl':
          'https://img.drz.lazcdn.com/static/bd/p/4a236d2b14835232137aead98f79989b.jpg_720x720q80.jpg',
      'dosageInstructions':
          '• Apply generously 15 minutes before sun exposure.\n• Reapply every 2 hours or after swimming.\n• Suitable for daily use.',
      'isInStock': true,
    },
    {
      'name': 'Aloe Vera Gel',
      'subtitle': '200ml · Soothing',
      'price': '40.00 EGP',
      'rating': 4.5,
      'category': 'Skin Care',
      'imageUrl':
          'https://img-1.kwcdn.com/product/fancy/db9767b0-76d0-4a13-9397-bce7231525ce.jpg?imageView2/2/w/800/q/70/format/avif',
      'dosageInstructions':
          '• Apply a thin layer to affected area.\n• Can be used 2–3 times daily.\n• Store in a cool, dry place.',
      'isInStock': true,
    },

    // ── Vitamins ──────────────────────────────────────────────────────────────
    {
      'name': 'Panadol Advance',
      'subtitle': '500mg · Pain Relief',
      'price': '15.00 EGP',
      'rating': 4.8,
      'category': 'Vitamins',
      'imageUrl':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTZyLXyKaTSIk-VNiOxIiV8g6Plf1ntvALL_Q&s',
      'dosageInstructions':
          '• Adults: 1–2 tablets every 4 to 6 hours as required.\n• Do not exceed 8 tablets in 24 hours.\n• Not suitable for children under 12.',
      'isInStock': true,
    },
    {
      'name': 'Vitamin D3',
      'subtitle': '1000 IU · Immunity',
      'price': '45.00 EGP',
      'rating': 4.9,
      'category': 'Vitamins',
      'imageUrl':
          'https://d3gr7hv60ouvr1.cloudfront.net/CACHE/images/products/11d38e8acf594a5b9990efca154312ce/0a8caf96f4e8ae637f0ce0aaa6442501.jpg',
      'dosageInstructions':
          '• Take 1 capsule daily with a meal.\n• Best taken with vitamin K2 for absorption.\n• Consult your doctor if pregnant.',
      'isInStock': true,
    },
    {
      'name': 'Omega-3 Fish Oil',
      'subtitle': '1000mg · Heart Health',
      'price': '80.00 EGP',
      'rating': 4.8,
      'category': 'Vitamins',
      'imageUrl':
          'https://encrypted-tbn3.gstatic.com/shopping?q=tbn:ANd9GcSH71Xw4w3jEiVVCt_D8A_IDGAHDevJoTrfT5Ja8FH3uzgRdnOZ6qsBui76jzqu8CWiydnET4eE-mxqYjVkzyGSQXBl_oO1dg_UEbo6JD2Hos4M3gLbp7bDL67I-2vDjBVVljGlUA&usqp=CAc',
      'dosageInstructions':
          '• Take 1–2 capsules daily with food.\n• Store in a cool, dry place after opening.\n• Not recommended if allergic to fish.',
      'isInStock': false,
    },
    {
      'name': 'Vitamin C 1000mg',
      'subtitle': 'Effervescent · Immunity',
      'price': '35.00 EGP',
      'rating': 4.7,
      'category': 'Vitamins',
      'imageUrl':
          'https://www.interpharma.co.th/static/media/gallery/2025/05/20/15/2839/1747729754.9937.interpharma%20vitamin%20c.png',
      'dosageInstructions':
          '• Dissolve 1 tablet in 200ml of water.\n• Take once daily, preferably with a meal.\n• Do not exceed the recommended dose.',
      'isInStock': true,
    },

    // ── Supplies ──────────────────────────────────────────────────────────────
    {
      'name': 'First Aid Kit',
      'subtitle': '32 Pieces · Complete',
      'price': '120.00 EGP',
      'rating': 4.9,
      'category': 'Supplies',
      'imageUrl':
          'https://images.emedicinehealth.com/images/article/main_image/first-aid-kit.jpg?output-quality=75',
      'dosageInstructions':
          '• Keep in an accessible location at home or in the car.\n• Check expiry dates regularly and replace used items.\n• Refer to enclosed instruction leaflet for usage.',
      'isInStock': true,
    },
    {
      'name': 'Surgical Gloves',
      'subtitle': 'Size M · Latex Free',
      'price': '20.00 EGP',
      'rating': 4.4,
      'category': 'Supplies',
      'imageUrl':
          'https://www.romsons.in/cdn/shop/files/1_9395f589-7e1d-41b7-b8b1-5248c003627b_1080x.jpg?v=1756535949',
      'dosageInstructions':
          '• Single use only — discard after use.\n• Check for tears before use.\n• Keep away from heat and direct sunlight.',
      'isInStock': true,
    },
    {
      'name': 'Digital Thermometer',
      'subtitle': 'Fast Read · 10 sec',
      'price': '85.00 EGP',
      'rating': 4.6,
      'category': 'Supplies',
      'imageUrl':
          'https://eg.jumia.is/unsafe/fit-in/500x500/filters:fill(white)/product/66/7519821/1.jpg?1006',
      'dosageInstructions':
          '• Clean probe with alcohol wipe before and after use.\n• Wait at least 30 minutes after eating/drinking for oral readings.\n• Replace battery when the low-battery indicator appears.',
      'isInStock': true,
    },
  ];

  /// Returns all products matching [category].
  static List<Map<String, dynamic>> byCategory(String category) =>
      all.where((p) => p['category'] == category).toList();

  /// Returns products whose name, subtitle, or category contains [query].
  static List<Map<String, dynamic>> search(String query) {
    final q = query.toLowerCase().trim();
    if (q.isEmpty) return [];
    return all
        .where((p) =>
            (p['name'] as String).toLowerCase().contains(q) ||
            (p['subtitle'] as String).toLowerCase().contains(q) ||
            (p['category'] as String).toLowerCase().contains(q))
        .toList();
  }

  /// Builds the [extra] map expected by [AppRoutes.productDetails].
  static Map<String, dynamic> toRouteExtra(Map<String, dynamic> product) => {
        'imageUrl': product['imageUrl'],
        'productName': product['name'],
        'productSubtitle': product['subtitle'],
        'price': product['price'],
        'rating': (product['rating'] as num).toDouble(),
        'dosageInstructions': product['dosageInstructions'] ??
            '• Follow the instructions on the package.\n• Consult a pharmacist if unsure.',
        'isInStock': product['isInStock'] ?? true,
      };
}