import 'package:flutter/material.dart';
import '../../view_models/products_view_model.dart';
import 'add_product_dialog.dart';

class AddProductSheet {
  static Future<void> show(BuildContext context, ProductsViewModel viewModel) {
    return AddProductDialog.show(context, viewModel);
  }
}
