import 'package:flutter/material.dart';

class NotAvailableDialog extends StatelessWidget {
  const NotAvailableDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return const AlertDialog.adaptive(
      title: Padding(
        padding: EdgeInsets.only(top: 20),
        child: Text(
          "Not Available",
          textAlign: TextAlign.center,
        ),
      ),
      content: Padding(
        padding: EdgeInsets.only(bottom: 20, left: 10, right: 10),
        child: Text(
          "We're still working on this feature. We appreciate your patience.",
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
