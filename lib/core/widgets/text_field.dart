import 'package:flutter/material.dart';

Widget textField({required TextEditingController controller, String? hint, String? label, int? maxLines}) {
  return TextField(
    controller: controller,
    maxLines: maxLines,
    decoration:  InputDecoration(
      labelText: label ,
      hintText: hint,
      border: OutlineInputBorder(),
    ),
  );
}
