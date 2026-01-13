import 'package:flutter/material.dart';
import '../models/patient.dart';
import '../services/patient_storage.dart';
import '../services/feedback_storage.dart';

class FeedbackScreen extends StatefulWidget {
  const FeedbackScreen({super.key});

  @override
  State<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends State<FeedbackScreen> {
  String selectedType = 'Khen ngợi'; // ✅ mặc định
  List<String> selectedTopics = [];
  Patient? selectedPatient;

  final TextEditingController contentController = TextEditingController();
  final TextEditingController otherTopicController = TextEditingController();

  bool get isOtherSelected => selectedTopics.contains('Khác');

  List<Patient> patients = [];
  bool isLoadingPatients = true;

  final List<String> topics = [
    'Dịch vụ tiện ích',
    'Quy trình, quy định',
    'Cơ sở vật chất',
    'Thái độ',
    'Chăm sóc',
    'Điều trị',
    'Khác',
  ];

  @override
  void initState() {
    super.initState();
    _loadPatients();
  }

  Future<void> _loadPatients() async {
    patients = await PatientStorage.getAllPatients();
    if (patients.isNotEmpty) {
      selectedPatient = patients.first;
    }
    setState(() => isLoadingPatients = false);
  }


  String getLastName(String fullName) {
    final parts = fullName.trim().split(' ');
    return parts.isNotEmpty ? parts.last : fullName;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lắng nghe khách hàng'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// CHỌN HỒ SƠ
            const Text('Chọn hồ sơ',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),

            if (isLoadingPatients)
              const Center(child: CircularProgressIndicator())
            else
              SizedBox(
                height: 90,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: patients.length,
                  itemBuilder: (context, index) {
                    final patient = patients[index];
                    final isSelected =
                        selectedPatient?.id == patient.id;

                    return GestureDetector(
                      onTap: () =>
                          setState(() => selectedPatient = patient),
                      child: Container(
                        width: 90,
                        margin: const EdgeInsets.only(right: 12),
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundColor: isSelected
                                  ? Colors.blue
                                  : Colors.grey.shade300,
                              child: const Icon(Icons.person,
                                  color: Colors.white),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              getLastName(patient.fullName),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

            if (selectedPatient != null) ...[
              const SizedBox(height: 8),
              Center(
                child: Text(
                  selectedPatient!.fullName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.blue,
                  ),
                ),
              ),
            ],

            const SizedBox(height: 24),

            /// LOẠI PHẢN HỒI
            const Text('Loại phản hồi',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildTypeItem(
                    icon: Icons.thumb_up_alt, title: 'Khen ngợi'),
                const SizedBox(width: 12),
                _buildTypeItem(
                    icon: Icons.lightbulb, title: 'Góp ý'),
              ],
            ),

            const SizedBox(height: 24),

            /// CHỦ ĐỀ PHẢN HỒI
            const Text('Chủ đề phản hồi',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: topics.map((topic) {
                final isSelected = selectedTopics.contains(topic);

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        selectedTopics.remove(topic);
                        if (topic == 'Khác') {
                          otherTopicController.clear();
                        }
                      } else {
                        selectedTopics.add(topic);
                      }
                    });
                  },
                  child: Chip(
                    label: Text(topic),
                    backgroundColor: isSelected
                        ? Colors.blue.shade50
                        : Colors.white,
                    side: BorderSide(
                      color: isSelected
                          ? Colors.blue
                          : Colors.grey.shade300,
                    ),
                  ),
                );
              }).toList(),
            ),

            if (isOtherSelected) ...[
              const SizedBox(height: 24),
              const Text(
                'Chủ đề phản hồi khác',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: otherTopicController,
                maxLength: 200,
                decoration: InputDecoration(
                  hintText: 'Nhập nội dung khác của bạn...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 24),

            /// NỘI DUNG
            const Text('Nội dung',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: contentController,
              maxLines: 6,
              maxLength: 700,
              decoration: InputDecoration(
                hintText: 'Nhập nội dung phản hồi...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ),

      /// NÚT GỬI
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: _submitFeedback,
              child: const Text('Gửi phản hồi'),
            ),
          ),
        ),
      ),
    );
  }

  /// ================= SUBMIT =================
  Future<void> _submitFeedback() async {
    FocusScope.of(context).unfocus();

    if (selectedPatient == null) {
      _toast('Vui lòng chọn hồ sơ bệnh nhân');
      return;
    }

    if (selectedTopics.isEmpty ||
        contentController.text.trim().isEmpty) {
      _toast('Vui lòng chọn chủ đề và nhập nội dung');
      return;
    }

    if (isOtherSelected &&
        otherTopicController.text.trim().isEmpty) {
      _toast('Vui lòng nhập chủ đề khác');
      return;
    }

    final List<String> finalTopics =
    selectedTopics.where((e) => e != 'Khác').toList();

    if (isOtherSelected) {
      finalTopics.add(otherTopicController.text.trim());
    }

    await FeedbackStorage.addFeedback(
      patientId: selectedPatient!.id!,
      type: selectedType,
      topics: finalTopics,
      content: contentController.text.trim(),
    );

    _toast('Gửi phản hồi thành công');
    Navigator.pop(context);
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  /// ================= TYPE ITEM =================
  Widget _buildTypeItem({
    required IconData icon,
    required String title,
  }) {
    final isSelected = selectedType == title;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedType = title),
        child: Stack(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                vertical: 10,
                horizontal: 12,
              ),
              decoration: BoxDecoration(
                color:
                isSelected ? Colors.blue.shade50 : Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color:
                  isSelected ? Colors.blue : Colors.grey.shade300,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    size: 18,
                    color:
                    isSelected ? Colors.blue : Colors.grey,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color:
                      isSelected ? Colors.blue : Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            /// ✓ CHECK ICON
            if (isSelected)
              const Positioned(
                top: 6,
                right: 6,
                child: Icon(
                  Icons.check_circle,
                  size: 16,
                  color: Colors.blue,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
