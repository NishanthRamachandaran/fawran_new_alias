import 'package:flutter/material.dart';
import 'package:fawran/core/utils/colors.dart';
import 'package:fawran/features/fawran_landing/data/lists.dart';
import 'package:fawran/features/fawran_landing/widgets/favourite_avatar_tile.dart';

class Favourites extends StatelessWidget {
  const Favourites({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Container(
      width: double.infinity,
      height: screenWidth * 0.35,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(screenWidth * 0.05),
        color: DefaultColors.blue00,
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          ...favouriteList.map((favourite) {
            final name = favourite.name;
            final avatarPath = favourite.avatar;
            final isCorporate = favourite.isCorporate;

            Widget avatar;

            if (avatarPath != null && avatarPath.isNotEmpty) {
              avatar = CircleAvatar(
                radius: screenWidth * 0.064,
                backgroundImage: AssetImage(avatarPath),
              );
            } else {
              // Show initials when no image provided
              final initials = name.isNotEmpty
                  ? name
                        .trim()
                        .split(' ')
                        .map((e) => e.isNotEmpty ? e[0] : '')
                        .take(2)
                        .join()
                  : '';
              avatar = CircleAvatar(
                backgroundColor: DefaultColors.white,
                radius: screenWidth * 0.064,
                child: CircleAvatar(
                  radius: screenWidth * 0.06,
                  backgroundColor: DefaultColors.blueLight1,
                  child: Text(
                    initials,
                    style: TextStyle(
                      color: DefaultColors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: screenWidth * 0.04,
                    ),
                  ),
                ),
              );
            }

            return Padding(
              padding: EdgeInsets.all(screenWidth * 0.045),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      avatar,
                                if (isCorporate)
                                  Positioned(
                                    top: -screenHeight * 0.008,
                                    right: screenWidth * 0.0025,
                                    child: Container(
                                      width: screenWidth * 0.12,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: screenWidth * 0.015,
                                        vertical: screenHeight * 0.001,
                                      ),
                                      decoration: BoxDecoration(
                                        color: DefaultColors.flatblue,
                                        borderRadius: BorderRadius.circular(screenWidth * 0.02),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'CORP',
                                          style: TextStyle(
                                            color: DefaultColors.white,
                                            fontSize: screenWidth * 0.022,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: screenWidth * 0.0013,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                    ],
                  ),
                            SizedBox(height: screenHeight * 0.005),
                            SizedBox(
                              width: screenWidth * 0.155,
                              child: Text(
                                name,
                                style: TextStyle(
                                  fontSize: screenWidth * 0.032,
                                  fontWeight: FontWeight.w500,
                                  color: DefaultColors.black,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.fade,
                              ),
                            ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
