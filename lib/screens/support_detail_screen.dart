import 'package:flutter/material.dart';
import '../data/support_data.dart';

class SupportDetailScreen extends StatelessWidget {
  final String title;
  final List<SupportSection> sections;

  const SupportDetailScreen({
    super.key,
    required this.title,
    required this.sections,
  });

  /// Các tiêu đề được tô xanh lá (bạn tự kiểm soát)
  static const List<String> greenTitles = [
    'ĐÃ KHÁM TẠI BỆNH VIỆN: NHỚ SỐ HỒ SƠ',
    'ĐÃ KHÁM TẠI BỆNH VIỆN: QUÊN SỐ HỒ SƠ',
    'CHƯA KHÁM TẠI BỆNH VIỆN',

    'ĐẶT KHÁM',
    'THANH TOÁN PHÍ KHÁM',
    'KIỂM TRA PHIẾU KHÁM',
    'ĐẶT HẸN TÁI KHÁM',

    'CHỌN PHIẾU KHÁM',
    'HỦY PHIẾU TRƯỚC NGÀY KHÁM',
    'HỦY PHIẾU TRONG NGÀY KHÁM',
    'HOÀN TIỀN',

    'NGƯỜI BỆNH ĐẾN BỆNH VIỆN KHÁM THEO HẸN',
    'KHÁM BỆNH VÀ THỰC HIỆN CẬN LÂM SÀNG',
    'NHẬN THUỐC',

    'THANH TOÁN ĐƠN THUỐC TRÊN ỨNG DỤNG',
  ];

  bool _isGreenTitle(String text) {
    return greenTitles.contains(text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: sections.length,
        itemBuilder: (context, index) {
          final section = sections[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ExpansionTile(
              /// ✅ MỞ SẴN 2 MỤC ĐẦU TIÊN (áp dụng cho mọi Hướng dẫn)
              initiallyExpanded: index < 2,
              title: Text(
                section.title,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: _isGreenTitle(section.title)
                      ? Colors.green
                      : Colors.black,
                ),
              ),
              children: [
                /// -------- Divider
                const Divider(thickness: 1),

                /// Danh sách bước
                ...section.steps.map(
                      (step) => Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    child: Row(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '-  ',
                          style: TextStyle(fontSize: 16),
                        ),
                        Expanded(
                          child: Text(
                            step.trim(),
                            style: const TextStyle(
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
