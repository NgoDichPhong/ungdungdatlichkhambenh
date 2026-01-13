import 'package:flutter/material.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<_HospitalInfo> hospitals = [
    _HospitalInfo(
      name: 'Bệnh viện Đa khoa Cơ sở 1',
      address: '215 Hồng Bàng, Phường Chợ Lớn, Thành phố Hồ Chí Minh',
      phone: '(84.28) 3855 4269',
      fax: '(84.28) 3950 6126',
      email: 'bvdhyd@umc.edu.vn',
      website: 'www.bvdaihoc.com.vn',
      image: 'lib/images/hospital_1.jpg',
    ),
    _HospitalInfo(
      name: 'Bệnh viện Đa khoa Cơ sở 2',
      address: '201 Nguyễn Chí Thanh, Phường Chợ Lớn, Thành phố Hồ Chí Minh',
      phone: '(84.28) 3955 5548',
      fax: '(84.28) 3955 9706',
      email: 'bvdaihoccoso2@umc.edu.vn',
      website: 'www.bvdaihoccoso2.com.vn',
      image: 'lib/images/hospital_2.jpg',
    ),
    _HospitalInfo(
      name: 'Bệnh viện Đa khoa Cơ sở 3',
      address: '221B Hoàng Văn Thụ, Phường Phú Nhuận, Thành phố Hồ Chí Minh',
      phone: '(84.28) 3845 1889',
      fax: '(84.28) 3844 4977',
      email: 'bvdaihoccoso3@umc.edu.vn',
      website: 'www.bvdaihoccoso3.com.vn',
      image: 'lib/images/hospital_3.jpg',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: hospitals.length, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Liên hệ'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildSegmentedControl(),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: hospitals.map(_buildHospitalTab).toList(),
            ),
          ),
        ],
      ),
    );
  }

  /// ===== SEGMENTED CONTROL
  Widget _buildSegmentedControl() {
    final tabs = ['Cơ sở 1', 'Cơ sở 2', 'Cơ sở 3'];

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final isSelected = _tabController.index == index;

          return Expanded(
            child: GestureDetector(
              onTap: () => _tabController.animateTo(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color:
                  isSelected ? const Color(0xFF1976D2) : Colors.transparent,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  tabs[index],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isSelected
                        ? Colors.white
                        : const Color(0xFF1976D2),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  /// ===== TAB CONTENT
  Widget _buildHospitalTab(_HospitalInfo info) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _infoCard(info),
          const SizedBox(height: 16),
          _imageCard(info.image),
        ],
      ),
    );
  }

  /// ===== THÔNG TIN BỆNH VIỆN (KHÔNG ICON)
  Widget _infoCard(_HospitalInfo info) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TÊN CƠ SỞ
          Text(
            info.name,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1976D2),
            ),
          ),

          const SizedBox(height: 6),

          /// ĐỊA CHỈ
          Text(
            info.address,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 14),
          const Divider(),
          const SizedBox(height: 8),

          _textRow('ĐT:', info.phone),
          _textRow('Fax:', info.fax),
          _textRow('Email:', info.email),
          _textRow('Website:', info.website),
        ],
      ),
    );
  }

  Widget _textRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$label ',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _imageCard(String imagePath) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Image.asset(
          imagePath,
          height: 200,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

/// ===== MODEL
class _HospitalInfo {
  final String name;
  final String address;
  final String phone;
  final String fax;
  final String email;
  final String website;
  final String image;

  _HospitalInfo({
    required this.name,
    required this.address,
    required this.phone,
    required this.fax,
    required this.email,
    required this.website,
    required this.image,
  });
}
