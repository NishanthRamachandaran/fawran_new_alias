import 'package:fawran/core/utils/colors.dart';
import 'package:fawran/features/fawran_new_alias/data/models.dart';
import 'package:flutter/material.dart';

class RequestCard extends StatelessWidget {
  final RequestItem item;

  const RequestCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;

    return Row(
      children: [
        SizedBox(width: screenWidth * 0.03),
        Container(
          height: screenHeight * 0.16,
          width: screenWidth * 0.65,
          margin: EdgeInsets.only(bottom: screenHeight * 0.016),
          padding: EdgeInsets.all(screenWidth * 0.03),
          decoration: BoxDecoration(
            color: DefaultColors.white,
            borderRadius: BorderRadius.circular(screenWidth * 0.0373),
            border: Border.all(color: DefaultColors.grayE6),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(screenWidth * 0.025),
                    decoration: BoxDecoration(
                      color: DefaultColors.blue03,
                      shape: BoxShape.circle,
                    ),
                    child: Transform.rotate(
                      angle: item.isReceived ? 1 : 1,
                      child: Icon(
                        item.isReceived
                            ? Icons.arrow_downward
                            : Icons.arrow_upward,
                        color: DefaultColors.flatblue,
                      ),
                    ),
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        item.amount,
                        style: TextStyle(
                          fontSize: screenWidth * 0.038,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        item.status,
                        style: TextStyle(
                          color: DefaultColors.gray0F,
                          fontSize: screenWidth * 0.032,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: screenHeight * 0.018),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: screenWidth * 0.035,
                        ),
                      ),
                      Text(
                        item.alias,
                          style: TextStyle(
                          color: DefaultColors.black.withOpacity(0.54),
                          fontSize: screenWidth * 0.030,
                        ),
                      ),
                    ],
                  ),

                  if (item.timeLeft.isNotEmpty)
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.03,
                        vertical: screenHeight * 0.015,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFFE7F4FF),
                        borderRadius: BorderRadius.circular(screenWidth * 0.0533),
                      ),
                      child: Text(
                        item.timeLeft,
                        style: TextStyle(
                          fontSize: screenWidth * 0.03,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF0080FF),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
