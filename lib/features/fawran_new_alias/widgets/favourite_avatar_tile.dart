import 'package:fawran/features/fawran_new_alias/data/models.dart';
import 'package:flutter/material.dart';
import 'package:fawran/core/utils/colors.dart';

class FavouriteAvatarTile extends StatelessWidget {
  final FavouriteItem item;

  const FavouriteAvatarTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;

    // ---- AVATAR ----
    Widget avatar;
    if (item.avatar != null && item.avatar!.isNotEmpty) {
      avatar = CircleAvatar(
        radius: screenWidth * 0.08,
        backgroundImage: AssetImage(item.avatar!),
      );
    } else {
      final initials = item.name.isNotEmpty
          ? item.name.trim().split(" ").map((e) => e[0]).take(2).join()
          : "";

      avatar = CircleAvatar(
        radius: screenWidth * 0.08,
        backgroundColor: DefaultColors.blue03,
        child: Text(
          initials,
          style: TextStyle(
            color: DefaultColors.grayD3,
            fontWeight: FontWeight.bold,
            fontSize: screenWidth * 0.05,
          ),
        ),
      );
    }

    return SizedBox(
      width: screenWidth * 0.22,
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              avatar,

              // ---- CORPORATE BADGE ----
              if (item.isCorporate)
                Positioned(
                  top: -10,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.025,
                      vertical: screenWidth * 0.010,
                    ),
                    decoration: BoxDecoration(
                      color: DefaultColors.flatblue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "CORP",
                      style: TextStyle(
                        color: DefaultColors.white,
                        fontSize: screenWidth * 0.030,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),

          SizedBox(height: screenWidth * 0.02),

          // ---- NAME ----
          Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: DefaultColors.blue9C,
              fontSize: screenWidth * 0.035,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
