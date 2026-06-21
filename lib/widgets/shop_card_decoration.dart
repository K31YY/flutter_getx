import 'package:flutter/material.dart';

class ShopCardDecoration {
  static BoxDecoration imageCard({
    required ImageProvider image,
    BoxFit fit = BoxFit.cover,
    double borderRadius = 25,
  }) {
    return BoxDecoration(
      image: DecorationImage(image: image, fit: fit),
      color: Colors.white,
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: const [BoxShadow(color: Colors.grey, blurRadius: 5)],
    );
  }

  static BoxDecoration placeholder({double borderRadius = 20}) {
    return BoxDecoration(
      color: Colors.grey.shade300,
      borderRadius: BorderRadius.circular(borderRadius),
    );
  }
}
