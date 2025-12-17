import 'package:fawran/core/utils/colors.dart';
import 'package:flutter/material.dart';

enum AliasFilter {
  aliasName,
  mobile,
  iban,
  corporate,
}

class ManageAliasesPage extends StatefulWidget {
  const ManageAliasesPage({super.key});

  @override
  State<ManageAliasesPage> createState() => _ManageAliasesPageState();
}

class _ManageAliasesPageState extends State<ManageAliasesPage> {
  AliasFilter _selectedFilter = AliasFilter.aliasName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: DefaultColors.blue,
      appBar: AppBar(
        backgroundColor: DefaultColors.blue,
        elevation: 0,
        title: const Text("Fawran Aliases"),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {},
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          color: DefaultColors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(28),
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 16),

            /// FILTER CHIPS
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  _chip("Alias name", AliasFilter.aliasName),
                  _chip("Mobile number", AliasFilter.mobile),
                  _chip("IBAN alias", AliasFilter.iban),
                  _chip("Corporate", AliasFilter.corporate),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// ALIAS LIST
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: _buildAliasList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// CHIP WIDGET
  Widget _chip(String text, AliasFilter filter) {
    final isSelected = _selectedFilter == filter;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(text),
        selected: isSelected,
        onSelected: (_) {
          setState(() => _selectedFilter = filter);
        },
        selectedColor: DefaultColors.blue_100,
        backgroundColor: DefaultColors.grayF3,
        labelStyle: TextStyle(
          color: isSelected
              ? DefaultColors.flatblue
              : DefaultColors.black.withOpacity(0.54),
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  /// LIST BASED ON FILTER
  List<Widget> _buildAliasList() {
    switch (_selectedFilter) {
      case AliasFilter.aliasName:
        return [
          _aliasTile(
            title: "QA391741074765912350",
            subtitle: "Savings Account xxxx2088",
          ),
        ];

      case AliasFilter.mobile:
        return [
          _aliasTile(
            title: "98765432",
            subtitle: "Savings Account xxxx2088",
          ),
        ];

      case AliasFilter.iban:
        return [
          _aliasTile(
            title: "QA58DOHB00001234567890",
            subtitle: "Current Account xxxx5544",
          ),
        ];

      case AliasFilter.corporate:
        return [
          _aliasTile(
            title: "CORP_123456",
            subtitle: "Corporate Account xxxx8899",
          ),
        ];
    }
  }

  /// ALIAS TILE (MATCHES CARD STYLE)
  Widget _aliasTile({
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: Color(0xFFE6F0FF),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.account_balance_wallet_outlined,
              color: Color(0xFF1E5ED6),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
