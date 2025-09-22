import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

enum SnackStatus {error, warning, info, success}

Map<String, List> enumColors = {
  'error': [],
  'warning': [],
  'info': [],
  'success': []
};

class CustomSnackBar {

  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showSnackBar(BuildContext context, SnackStatus status, String content) {
    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        width: 300,
        behavior: SnackBarBehavior.floating,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
          side: const BorderSide(color: Color(0xffDE3163)),
        ),
        dismissDirection: DismissDirection.horizontal,
        duration: const Duration(seconds: 4),
        content: Row(
          children: [
            const Icon(Symbols.report, size: 26, color: Color(0xffFF7F7F)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                content,
                style: const TextStyle(color: Colors.black87, fontSize: 14),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xffFFE4E1),
      )
    );
  }
}
