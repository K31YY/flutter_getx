import 'package:flutter/material.dart';
import 'package:flutter_project_getx/modules/shop/product/product_controller.dart';
import 'package:flutter_project_getx/widgets/dismiss_keyboard_wrapper.dart';
import 'package:flutter_project_getx/widgets/product_form_widget.dart';
import 'package:get/get.dart';

class ItemDetail extends StatelessWidget {
  final int id;
  final int index;
  ItemDetail({super.key, required this.id, required this.index});

  final ProductController controller = Get.put(ProductController());
  final nameController = TextEditingController();
  final priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return DismissKeyboardWrapper(
      child: Scaffold(
        appBar: AppBar(title: Text(id == 0 ? 'Popular' : 'Latest')),
        body: ProductFormWidget(
          controller: controller,
          nameController: nameController,
          priceController: priceController,
        ),
      ),
    );
  }
}
