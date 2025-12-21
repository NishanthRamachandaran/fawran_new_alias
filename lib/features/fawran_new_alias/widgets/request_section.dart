import 'package:fawran/features/fawran_new_alias/data/lists.dart';
import 'package:fawran/features/fawran_new_alias/widgets/request_card.dart';
import 'package:fawran/features/fawran_new_alias/widgets/request_tabs.dart';
import 'package:flutter/material.dart';


class RequestSection extends StatefulWidget {
  const RequestSection({super.key});

  @override
  State<RequestSection> createState() => _RequestSectionState();
}

class _RequestSectionState extends State<RequestSection> {
  int selectedTab = 0; // 0 = Received, 1 = Sent

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenWidth = mediaQuery.size.width;
    final screenHeight = mediaQuery.size.height;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ------- TWO BARS -------
        RequestTabs(
          selectedIndex: selectedTab,
          receivedCount: receivedRequests.length,
          sentCount: sentRequests.length,
          onTabChange: (index) {
            setState(() {
              selectedTab = index;
            });
          },
        ),

        SizedBox(height: screenHeight * 0.02),

        // ------- LIST VIEW ------
        SizedBox(
          height: screenHeight * 0.20, // card height
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: selectedTab == 0
                ? receivedRequests.length
                : sentRequests.length,
            itemBuilder: (_, index) {
              final item = selectedTab == 0
                  ? receivedRequests[index]
                  : sentRequests[index];

              return Padding(
                padding: EdgeInsets.only(right: screenWidth * 0.032),
                child: RequestCard(item: item),
              );
            },
          ),
        ),
      ],
    );
  }
}
