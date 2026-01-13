import 'package:flutter/material.dart';
import '../data/support_faq_data.dart';
import 'support_faq_detail_screen.dart';

class SupportFaqScreen extends StatefulWidget {
  const SupportFaqScreen({super.key});

  @override
  State<SupportFaqScreen> createState() => _SupportFaqScreenState();
}

class _SupportFaqScreenState extends State<SupportFaqScreen> {
  int selectedIndex = 0;
  final ScrollController _tabController = ScrollController();

  final List<String> tabs = const [
    'VẤN ĐỀ CHUNG',
    'TÀI KHOẢN',
    'THANH TOÁN',
    'QUY ĐỊNH ĐẶT KHÁM',
  ];

  void _scrollToCenter(int index) {
    const double tabWidth = 120;
    final screenWidth = MediaQuery.of(context).size.width;

    final offset =
        index * tabWidth - screenWidth / 2 + tabWidth / 2;

    _tabController.animateTo(
      offset.clamp(
        _tabController.position.minScrollExtent,
        _tabController.position.maxScrollExtent,
      ),
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final selectedTab = tabs[selectedIndex];
    final faqs = supportFaqTabs[selectedTab]!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// ===== TAB TEXT (KHÔNG KHUNG)
        SizedBox(
          height: 40,
          child: ListView.builder(
            controller: _tabController,
            scrollDirection: Axis.horizontal,
            itemCount: tabs.length,
            itemBuilder: (context, index) {
              final isSelected = index == selectedIndex;

              return GestureDetector(
                onTap: () {
                  setState(() => selectedIndex = index);
                  _scrollToCenter(index);
                },
                child: SizedBox(
                  width: 120,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 200),
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                          color:
                          isSelected ? Colors.blue : Colors.grey,
                        ),
                        child: Text(
                          tabs[index],
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 6),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        height: 2,
                        width: isSelected ? 24 : 0,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 16),

        /// ===== LIST FAQ (CHỮ GIỐNG QUY TRÌNH)
        Expanded(
          child: ListView.builder(
            itemCount: faqs.length,
            itemBuilder: (context, index) {
              final faq = faqs[index];

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DefaultTextStyle.merge(
                  style: const TextStyle(color: Colors.black),
                  child: ListTile(
                    leading: const Icon(
                      Icons.help_outline,
                      color: Colors.blue,
                    ),
                    title: Text(faq.question),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SupportFaqDetailScreen(
                            question: faq.question,
                            answer: faq.answer,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
