import 'package:flutter/material.dart';

Future<String?> showAliasTypeBottomSheet(BuildContext context) {
  final mq = MediaQuery.of(context);
  final screenWidth = mq.size.width;
  final screenHeight = mq.size.height;

  return showModalBottomSheet<String>(
    context: context,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(screenWidth * 0.0533)),
    ),
    builder: (_) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: screenHeight * 0.015),
          _item(context, "Mobile Number"),
          _item(context, "Alias Name"),
          SizedBox(height: screenHeight * 0.015),
        ],
      );
    },
  );
}

Widget _item(BuildContext context, String value) {
  return ListTile(
    title: Text(value),
    onTap: () => Navigator.pop(context, value),
  );
}
