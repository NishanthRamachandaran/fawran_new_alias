
import 'package:fawran/features/fawran_new_alias/pages/alias_confirmation_page.dart';
import 'package:fawran/features/fawran_new_alias/widgets/alias_type_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:fawran/features/fawran_new_alias/data/models.dart';
import 'package:fawran/features/fawran_new_alias/widgets/account_bottom_sheet.dart';
import 'package:fawran/core/utils/colors.dart';

class AliasDetailsPage extends StatefulWidget {
  const AliasDetailsPage({super.key});

  @override
  State<AliasDetailsPage> createState() => _AliasDetailsPageState();
}

class _AliasDetailsPageState extends State<AliasDetailsPage> {
  AccountModel? _selectedAccount;
  String? _selectedAliasType;

  final _accountCtrl = TextEditingController();
  final _aliasTypeCtrl = TextEditingController();
  final _aliasValueCtrl = TextEditingController();

  bool _showAliasRules = false;
  bool _validLength = false;
  bool _noSpaces = false;
  bool _noSpecialChars = false;

  static const int minLen = 3;
  static const int maxLen = 30;

  bool get _canProceed {
    if (_selectedAccount == null ||
        _aliasTypeCtrl.text.isEmpty ||
        _aliasValueCtrl.text.isEmpty) {
      return false;
    }

    if (_selectedAliasType == "Alias Name") {
      return _validLength && _noSpaces && _noSpecialChars;
    }

    return true;
  }

  void _validateAliasName(String value) {
    setState(() {
      _validLength = value.length >= minLen && value.length <= maxLen;
      _noSpaces = !value.contains(' ');
      _noSpecialChars = RegExp(r'^[a-zA-Z0-9]*$').hasMatch(value);
    });
  }

  @override
  void dispose() {
    _accountCtrl.dispose();
    _aliasTypeCtrl.dispose();
    _aliasValueCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;
    final ruleItemWidth = (screenWidth - 64) / 2;

    return Scaffold(
      backgroundColor: DefaultColors.white,
      appBar: AppBar(
        title: const Text("Alias Details"),
        backgroundColor: DefaultColors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(screenWidth * 0.0426),
        child: Column(
          children: [
            /// Account picker
            _field(
              controller: _accountCtrl,
              label: "Account to be linked to the alias",
              readOnly: true,
              suffixIcon: Icons.keyboard_arrow_down,
              onTap: () async {
                final result = await showAccountBottomSheet(context);
                if (result != null) {
                  setState(() {
                    _selectedAccount = result;
                    _accountCtrl.text =
                        "${result.title} ${result.subtitle}";
                  });
                }
              },
            ),

            SizedBox(height: screenWidth * 0.04),

            /// Alias type picker
            _field(
              controller: _aliasTypeCtrl,
              label: "Alias Type",
              readOnly: true,
              suffixIcon: Icons.keyboard_arrow_down,
              onTap: () async {
                final result = await showAliasTypeBottomSheet(context);
                if (result != null) {
                  setState(() {
                    _selectedAliasType = result;
                    _aliasTypeCtrl.text = result;
                    _aliasValueCtrl.clear();
                    _showAliasRules = false;
                  });
                }
              },
            ),

            SizedBox(height: screenHeight * 0.02),

            /// Alias value field
            _field(
              controller: _aliasValueCtrl,
              label: _selectedAliasType == "Alias Name"
                  ? "Enter Alias Name"
                  : "Enter Mobile Number",
              keyboardType: _selectedAliasType == "Alias Name"
                  ? TextInputType.text
                  : TextInputType.phone,
              onTap: () {
                if (_selectedAliasType == "Alias Name") {
                  setState(() => _showAliasRules = true);
                }
              },
              onChanged: (val) {
                if (_selectedAliasType == "Alias Name") {
                  _validateAliasName(val);
                } else {
                  setState(() {});
                }
              },
            ),

            /// Alias rules
            if (_selectedAliasType == "Alias Name" && _showAliasRules) ...[
              SizedBox(height: screenWidth * 0.03),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  _ruleItem(
                    context,
                    width: ruleItemWidth,
                    text: "Between $minLen-$maxLen characters",
                    valid: _validLength,
                  ),
                  _ruleItem(
                    context,
                    width: ruleItemWidth,
                    text: "No special characters",
                    valid: _noSpecialChars,
                  ),
                  _ruleItem(
                    context,
                    width: ruleItemWidth,
                    text: "No space",
                    valid: _noSpaces,
                  ),
                  _ruleItem(
                    context,
                    width: ruleItemWidth,
                    text:
                        "Should be $minLen-$maxLen Characters long",
                    valid: _validLength,
                  ),
                ],
              ),
              SizedBox(height: screenWidth * 0.03),
              _notesBox(context),
            ],

            const Spacer(),

            /// ✅ PROCEED BUTTON 
            SizedBox(
              width: double.infinity,
              height: screenWidth * 0.12,
              child: ElevatedButton(
                onPressed: _canProceed
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AliasConfirmationPage(
                              aliasType: _selectedAliasType!,
                              aliasValue: _aliasValueCtrl.text,
                              account: _selectedAccount!,
                            ),
                          ),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _canProceed
                      ? DefaultColors.blue98
                      : Colors.grey.shade400,
                  disabledBackgroundColor: Colors.grey.shade400,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: _canProceed ? 2 : 0,
                ),
                child: Text(
                  "Proceed",
                  style: TextStyle(
                    fontSize: screenWidth * 0.038,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    bool readOnly = false,
    TextInputType? keyboardType,
    IconData? suffixIcon,
    VoidCallback? onTap,
    ValueChanged<String>? onChanged,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: readOnly,
      keyboardType: keyboardType,
      onTap: onTap,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        suffixIcon: suffixIcon != null ? Icon(suffixIcon) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _ruleItem(
    BuildContext context, {
    required double width,
    required String text,
    required bool valid,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;

    return SizedBox(
      width: width,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            valid ? Icons.check_circle : Icons.cancel,
            size: screenWidth * 0.038,
            color:
                valid ? DefaultColors.green_0 : DefaultColors.red_0,
          ),
          SizedBox(width: screenWidth * 0.016),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: screenWidth * 0.033,
                color: DefaultColors.black.withOpacity(0.87),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _notesBox(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      padding: EdgeInsets.all(screenWidth * 0.032),
      decoration: BoxDecoration(
        color: DefaultColors.blueFF,
        borderRadius: BorderRadius.circular(screenWidth * 0.02),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline,
              size: screenWidth * 0.048,
              color: DefaultColors.blue),
          SizedBox(width: screenWidth * 0.02),
          Expanded(
            child: Text(
              "Notes: Alias should not contain any offensive words.",
              style: TextStyle(
                fontSize: screenWidth * 0.032,
                fontWeight: FontWeight.w500,
                color: DefaultColors.black.withOpacity(0.87),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
