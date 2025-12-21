import 'package:fawran/core/utils/colors.dart';
import 'package:fawran/features/fawran_new_alias/data/lists.dart';
import 'package:fawran/features/fawran_new_alias/data/models.dart';
import 'package:flutter/material.dart';


Future<AccountModel?> showAccountBottomSheet(BuildContext context) {
  return showModalBottomSheet<AccountModel>(
    context: context,
    backgroundColor: DefaultColors.white,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (ctx) {
      return const _AccountBottomSheet();
    },
  );
}

class _AccountBottomSheet extends StatelessWidget {
  const _AccountBottomSheet();

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(screenWidth * 0.0426, screenHeight * 0.015, screenWidth * 0.0426, screenHeight * 0.03),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            /// HANDLE
            Center(
              child: Container(
                width: screenWidth * 0.1066,
                height: screenHeight * 0.005,
                decoration: BoxDecoration(
                  color: DefaultColors.grayE6,
                  borderRadius: BorderRadius.circular(screenWidth * 0.0053),
                ),
              ),
            ),

            SizedBox(height: screenWidth * 0.04),

            /// TITLE
            Text(
              'Choose account to be linked',
              style: TextStyle(
                fontSize: screenWidth * 0.048,
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: screenHeight * 0.0075),

            /// SUBTITLE
            Text(
              'Select the account you want to link to this alias',
              style: TextStyle(
                fontSize: screenWidth * 0.034,
                color: DefaultColors.gray8A,
              ),
            ),

            SizedBox(height: screenHeight * 0.025),

            /// ACCOUNT LIST
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: accounts.length,
                separatorBuilder: (_, __) =>
                  Divider(height: screenHeight * 0.03, color: DefaultColors.grayE6),
              itemBuilder: (context, index) {
                final account = accounts[index];

                return InkWell(
                  onTap: () => Navigator.pop(context, account),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// LEFT TEXT
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              account.title,
                              style: TextStyle(
                                fontSize: screenWidth * 0.04,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.005),
                            Text(
                              account.subtitle,
                              style: TextStyle(
                                  fontSize: screenWidth * 0.0346,
                                  color: DefaultColors.gray8A,
                                ),
                            ),
                          ],
                        ),
                      ),

                      /// RIGHT BALANCE
                      Text(
                        account.balance,
                        style: TextStyle(
                          fontSize: screenWidth * 0.0373,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
