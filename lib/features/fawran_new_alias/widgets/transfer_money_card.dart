import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:fawran/core/utils/colors.dart';

class TransferMoneyCard extends StatelessWidget {
  const TransferMoneyCard({super.key});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;

    return Container(
      width: screenWidth,
      height: screenHeight * 0.125,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(screenWidth * 0.04),
        gradient: LinearGradient(
          colors: [
            DefaultColors.blueLightBase,
            DefaultColors.dashboardLightBlue,
          ],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(top: screenHeight * 0.018, bottom: screenHeight * 0.018, left: screenWidth * 0.064, right: screenWidth * 0.064),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Transfer Money",
                  style: TextStyle(
                    color: DefaultColors.white,
                    fontSize: screenWidth * 0.048,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "Free 5 International Transfers",
                  style: TextStyle(
                    color: DefaultColors.white,
                    fontSize: screenWidth * 0.0373,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SvgPicture.asset("assets/images/transfer.svg"),
          ],
        ),
      ),
    );
  }
}
