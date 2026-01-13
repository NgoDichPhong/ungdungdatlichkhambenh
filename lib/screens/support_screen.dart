import 'package:flutter/material.dart';
import '../data/support_data.dart';
import 'support_detail_screen.dart';
import 'support_faq_screen.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  bool isProcessSelected = true; // QUY TRÌNH mặc định

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hỗ trợ'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Trang thông tin hỗ trợ khách hàng',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Số tổng đài: 1900 1607',
              style: TextStyle(
                fontSize: 16,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            /// Tabs QUY TRÌNH / CÂU HỎI THƯỜNG GẶP
            Row(
              children: [
                SizedBox(
                  width: 130,
                  child: _buildTabButton(
                    icon: Icons.list_alt,
                    text: 'QUY TRÌNH',
                    selected: isProcessSelected,
                    onTap: () {
                      setState(() => isProcessSelected = true);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildTabButton(
                    icon: Icons.help_outline,
                    text: 'CÂU HỎI THƯỜNG GẶP',
                    selected: !isProcessSelected,
                    onTap: () {
                      setState(() => isProcessSelected = false);
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            /// Nội dung
            Expanded(
              child: isProcessSelected
                  ? ListView.builder(
                itemCount: supportProcesses.length,
                itemBuilder: (context, index) {
                  final process = supportProcesses[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(
                        Icons.menu_book,
                        color: Colors.blue,
                      ),
                      title: Text(process.listTitle),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SupportDetailScreen(
                              title: process.detailTitle,
                              sections: process.sections,
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              )
                  : const SupportFaqScreen(), // ✅ FAQ dùng file riêng
            ),
          ],
        ),
      ),
    );
  }

  /// Button QUY TRÌNH / FAQ
  Widget _buildTabButton({
    required IconData icon,
    required String text,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(
        icon,
        color: selected ? Colors.white : Colors.blue,
      ),
      label: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: selected ? Colors.white : Colors.blue,
          fontWeight: FontWeight.w600,
        ),
      ),
      style: OutlinedButton.styleFrom(
        backgroundColor: selected ? Colors.blue : Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14),
        side: const BorderSide(color: Colors.blue),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
