import 'package:flutter/material.dart';
import 'package:flutter_project_getx/modules/shop/product/product_controller.dart';
import 'package:flutter_project_getx/widgets/product_form_widget.dart';
import 'package:get/get.dart';

class ProductPage extends StatelessWidget {
  final ProductController controller = Get.put(ProductController());
  final nameController = TextEditingController();
  final priceController = TextEditingController();

  ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Product Manager")),
      body: ProductFormWidget(
        controller: controller,
        nameController: nameController,
        priceController: priceController,
      ),
    );
  }
}
