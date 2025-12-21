import 'package:fawran/features/fawran_new_alias/pages/alias_details_page.dart';
import 'package:flutter/material.dart';
import 'package:fawran/core/utils/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AliasInfoBanner extends StatelessWidget {
  const AliasInfoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.0426),
      child: InkWell(
        borderRadius: BorderRadius.circular(screenWidth * 0.0533),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AliasDetailsPage(),
            ),
          );
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.0426, vertical: screenHeight * 0.0175),
          decoration: BoxDecoration(
            color: DefaultColors.white,
            borderRadius: BorderRadius.circular(screenWidth * 0.0533),
            border: Border.all(color: DefaultColors.grayE6),
          ),
          child: Row(
            children: [
              /// LEFT ICON
              Container(
                width: screenWidth * 0.11,
                height: screenWidth * 0.11,
                decoration: BoxDecoration(
                  color: DefaultColors.blue03,
                  borderRadius: BorderRadius.circular(screenWidth * 0.0373),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    "assets/images/usa.svg",
                    width: screenWidth * 0.055,
                  ),
                ),
              ),

              SizedBox(width: screenWidth * 0.03),

              /// TEXT
              Expanded(
                child: Text(
                  "You can view, manage and\ncreate new Aliases here.",
                  style: TextStyle(
                    fontSize: screenWidth * 0.035,
                    fontWeight: FontWeight.w500,
                    height: 1.4,
                  ),
                ),
              ),

              /// RIGHT ACTION
              Text(
                "Your Aliases",
                style: TextStyle(
                  fontSize: screenWidth * 0.035,
                  fontWeight: FontWeight.w600,
                  color: DefaultColors.flatblue,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
