import 'package:fawran/features/fawran_new_alias/data/models.dart';
import 'package:fawran/features/fawran_new_alias/pages/manage_aliases_page.dart';
import 'package:flutter/material.dart';
import 'package:fawran/core/utils/colors.dart';

class AliasSuccessBottomSheet extends StatelessWidget {
  final String aliasType;
  final String aliasValue;
  final AccountModel account;

  const AliasSuccessBottomSheet({
    super.key,
    required this.aliasType,
    required this.aliasValue,
    required this.account,
  });

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final height = mediaQuery.size.height * 0.75;
    final screenWidth = mediaQuery.size.width;

    return SafeArea(
      child: Container(
        height: height, // ✅ 3/4 screen
        decoration: BoxDecoration(
          color: DefaultColors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(28),
          ),
        ),
        padding: EdgeInsets.fromLTRB(16, 12, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /// Drag Handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: DefaultColors.grayE6,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// ✅ SUCCESS GIF (TOP)
            Center(
              child: Image.asset(
                  "assets/gif/task_success_gif.gif",
                  width: screenWidth * 0.33,
                ),
            ),

            const SizedBox(height: 12),

            /// Header
            const Text(
              "Alias Added Successfully !",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              "Please Confirm the Details",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: screenWidth * 0.035,
                color: DefaultColors.black.withOpacity(0.54),
              ),
            ),

            const SizedBox(height: 16),

            /// Summary Card
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: DefaultColors.grayE6),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _row("Fawran Alias type", aliasType),
                  _divider(),
                  _row(
                    aliasType == "Mobile Number"
                        ? "Mobile number"
                        : "Alias Name",
                    aliasValue,
                  ),
                  _divider(),
                  _row(
                    "Account to be linked to the alias",
                    "${account.title} ${account.subtitle}",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// Info Note
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: DefaultColors.blue03,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 18,
                    color: DefaultColors.flatblue,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "You can use your Fawran alias to send and receive money instantly within Qatar",
                      textAlign: TextAlign.left,
                      style: TextStyle(
                        fontSize: screenWidth * 0.033,
                        color: DefaultColors.gray79,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            /// Manage Aliases
            Align(
              alignment: Alignment.center,
              child: TextButton(
                onPressed: () {
                 Navigator.pop(context);
                 Navigator.push(
                   context,
                   MaterialPageRoute(
                     builder: (_) => ManageAliasesPage(),
                   ),
                 );
                },
                child: Text(
                  "Manage Aliases",
                  style: TextStyle(
                    color: DefaultColors.flatblue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),

            /// Close Button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); // close sheet
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: DefaultColors.blue98,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text("Close", style: TextStyle(color: DefaultColors.white),
              ),
            ),
          )  ],
        ),
      ),
    );
  }

  static Widget _row(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            textAlign: TextAlign.left,
            style: TextStyle(
              fontSize: 12,
              color: DefaultColors.black.withOpacity(0.54),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.left,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: DefaultColors.black.withOpacity(0.87),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _divider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: DefaultColors.grayF3,
    );
  }
}
