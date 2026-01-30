import 'package:flutter/material.dart';
import 'package:pinterest_clone/core/widgets/not_available_dialog.dart';

void showNotAvailableDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (_) => const NotAvailableDialog(),
  );
}
