import 'package:fawran/core/utils/colors.dart';
import 'package:flutter/material.dart';

class RequestTabs extends StatelessWidget {
  final int selectedIndex;
  final int receivedCount;
  final int sentCount;
  final Function(int) onTabChange;

  const RequestTabs({
    super.key,
    required this.selectedIndex,
    required this.receivedCount,
    required this.sentCount,
    required this.onTabChange,
  });

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final width = mediaQuery.size.width;

    return Padding(
      padding: EdgeInsets.only(left: width * 0.035, right: width * 0.035),
      child: Row(
        children: [
          _buildTab(
            context,
            label: "Received ($receivedCount)",
            index: 0,
            isSelected: selectedIndex == 0,
          ),
          SizedBox(width: width * 0.03),
          _buildTab(
            context,
            label: "Sent ($sentCount)",
            index: 1,
            isSelected: selectedIndex == 1,
          ),
        ],
      ),
    );
  }

  Widget _buildTab(
    BuildContext context, {
    required String label,
    required int index,
    required bool isSelected,
  }) {
    final mediaQuery = MediaQuery.of(context);
    final width = mediaQuery.size.width;

    return GestureDetector(
      onTap: () => onTabChange(index),
      child: Container(
        width: width * 0.45,
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.06,
          vertical: width * 0.03,
        ),
        decoration: BoxDecoration(
          color: isSelected ? DefaultColors.flatblue : DefaultColors.blue03,
          borderRadius: BorderRadius.circular(width * 0.0853),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? DefaultColors.white : DefaultColors.black.withOpacity(0.87),
              fontWeight: FontWeight.w600,
              fontSize: width * 0.035,
            ),
          ),
        ),
      ),
    );
  }
}
