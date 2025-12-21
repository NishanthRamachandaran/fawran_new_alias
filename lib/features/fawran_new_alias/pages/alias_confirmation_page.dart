import 'package:fawran/features/fawran_new_alias/data/models.dart';
import 'package:fawran/features/fawran_new_alias/widgets/alias_success_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:fawran/core/utils/colors.dart';

class AliasConfirmationPage extends StatelessWidget {
  final String aliasType;
  final String aliasValue;
  final AccountModel account;

  const AliasConfirmationPage({
    super.key,
    required this.aliasType,
    required this.aliasValue,
    required this.account,
  });

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;

    return Scaffold(  
      backgroundColor: DefaultColors.blue,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: DefaultColors.blue,
        title: const Text("Confirm Alias Details"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: DefaultColors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(screenWidth * 0.0746),
          ),
        ),
        padding: EdgeInsets.all(screenWidth * 0.0426),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Page subtitle
            Text(
              "Please Confirm the Details",
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: screenWidth * 0.033,
                color: DefaultColors.black.withOpacity(0.54),
              ),
            ),

            SizedBox(height: screenHeight * 0.02),

            /// Summary Card
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: DefaultColors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: DefaultColors.grayE6),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _summaryRow(context,
                    label: "Fawran Alias type",
                    value: aliasType,
                  ),
                  _divider(),
                  _summaryRow(context,
                    label: aliasType == "Mobile Number"
                        ? "Mobile number"
                        : "Alias Name",
                    value: aliasValue,
                  ),
                  _divider(),
                  _summaryRow(context,
                    label: "Account to be linked to the alias",
                    value:
                        "${account.title} ${account.subtitle}",
                  ),
                ],
              ),
            ),

            const Spacer(),

            /// Confirm Button
            SizedBox(
              width: double.infinity,
              height: screenHeight * 0.06,
              child: ElevatedButton(
              onPressed: () {
    showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: DefaultColors.transparent,
    builder: (_) => AliasSuccessBottomSheet(
      aliasType: aliasType,
      aliasValue: aliasValue,
      account: account,
    ),
  );
},


                style: ElevatedButton.styleFrom(
                  backgroundColor: DefaultColors.blue98,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(screenWidth * 0.032),
                  ),
                ),
                child: Text("Confirm", style: TextStyle(fontSize: screenWidth * 0.04,color: DefaultColors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// One row inside the summary card (LEFT ALIGNED)
  Widget _summaryRow(BuildContext context, {
    required String label,
    required String value,
  }) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.0426,
          vertical: screenHeight * 0.0175,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: screenWidth * 0.032,
                color: DefaultColors.black.withOpacity(0.54),
              ),
            ),
            SizedBox(height: screenHeight * 0.005),
            Text(
              value,
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: screenWidth * 0.04,
                fontWeight: FontWeight.w600,
                color: DefaultColors.black.withOpacity(0.87),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: DefaultColors.grayF3,
    );
  }
}
