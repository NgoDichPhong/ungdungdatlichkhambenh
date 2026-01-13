import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/admission.dart';
import '../services/admission_storage.dart';
import 'admission_confirm_screen.dart';
import 'admission_detail_screen.dart';

class AdmissionRegisterScreen extends StatefulWidget {
  const AdmissionRegisterScreen({super.key});

  @override
  State<AdmissionRegisterScreen> createState() =>
      _AdmissionRegisterScreenState();
}

class _AdmissionRegisterScreenState extends State<AdmissionRegisterScreen>
    with TickerProviderStateMixin {
  late TabController mainTab;
  late TabController historyTab;

  final _userId = FirebaseAuth.instance.currentUser!.uid;

  // ================== CONTROLLERS ==================
  final _nameController = TextEditingController();
  final _provinceController = TextEditingController();
  final _reasonController = TextEditingController();
  final _phoneController = TextEditingController();
  final _cccdController = TextEditingController();
  final _emergencyNameController = TextEditingController();
  final _otherRelationController = TextEditingController();

  DateTime? _dob;
  DateTime? _admissionDate;
  String _gender = 'Nam';

  AdmissionType _admissionType = AdmissionType.voluntary;

  // ================== DROPDOWN DATA ==================
  final List<String> _specialties = [
    'Tim mạch',
    'Ngoại khoa',
    'Sản - Phụ khoa',
    'Nhi khoa',
    'Ung bướu',
    'Tai - Mũi - Họng',
    'Nhãn khoa',
    'Thần kinh',
  ];

  final List<String> _relations = [
    'Bản thân',
    'Gia đình',
    'Bạn bè',
    'Người thân',
    'Người chăm sóc',
    'Khác',
  ];

  String? _selectedSpecialty;
  String _selectedRelation = 'Gia đình';

  @override
  void initState() {
    super.initState();
    mainTab = TabController(length: 2, vsync: this);
    historyTab = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    mainTab.dispose();
    historyTab.dispose();
    _nameController.dispose();
    _provinceController.dispose();
    _reasonController.dispose();
    _phoneController.dispose();
    _cccdController.dispose();
    _emergencyNameController.dispose();
    _otherRelationController.dispose();
    super.dispose();
  }

  // ================== DATE PICKER ==================
  Future<void> _pickDate({
    required DateTime first,
    required void Function(DateTime) onPick,
  }) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: first,
      lastDate: DateTime(2100),
    );
    if (picked != null) onPick(picked);
  }

  // ================== SUBMIT ==================
  Future<void> _submit() async {
    if (_nameController.text.isEmpty ||
        _phoneController.text.isEmpty ||
        _cccdController.text.isEmpty ||
        _provinceController.text.isEmpty ||
        _selectedSpecialty == null ||
        _reasonController.text.isEmpty ||
        _emergencyNameController.text.isEmpty ||
        (_selectedRelation == 'Khác' &&
            _otherRelationController.text.isEmpty) ||
        _dob == null ||
        _admissionDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập đầy đủ thông tin')),
      );
      return;
    }

    final admission = Admission(
      userId: _userId,
      fullName: _nameController.text.trim(),
      dateOfBirth: _dob!,
      gender: _gender,
      address: _provinceController.text.trim(),
      province: _provinceController.text.trim(),
      phone: _phoneController.text.trim(),
      identityNumber: _cccdController.text.trim(),
      specialty: _selectedSpecialty!,
      admissionDate: _admissionDate!,
      reason: _reasonController.text.trim(),
      status: AdmissionStatus.pending,
      admissionType: _admissionType,
      emergencyName: _emergencyNameController.text.trim(),
      emergencyRelation: _selectedRelation == 'Khác'
          ? _otherRelationController.text.trim()
          : _selectedRelation,
      emergencyPhone: _phoneController.text.trim(),
      hasInsurance: false,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AdmissionConfirmScreen(admission: admission),
      ),
    );
  }

  // ================== UI ==================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: const Text('Đăng ký nhập viện'),
        bottom: TabBar(
          controller: mainTab,
          tabs: const [
            Tab(text: 'Đăng ký'),
            Tab(text: 'Lịch sử'),
          ],
        ),
      ),
      body: TabBarView(
        controller: mainTab,
        children: [
          _buildRegisterTab(),
          _buildHistoryTab(),
        ],
      ),
    );
  }

  // ================== TAB ĐĂNG KÝ ==================
  Widget _buildRegisterTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _input(_nameController, 'Họ tên bệnh nhân'),
          const SizedBox(height: 12),

          _dateField(
            'Ngày sinh',
            _dob,
                () => _pickDate(
              first: DateTime(1900),
              onPick: (d) => setState(() => _dob = d),
            ),
          ),
          const SizedBox(height: 12),

          DropdownButtonFormField(
            value: _gender,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.normal,
              color: Colors.black,
            ),
            decoration: const InputDecoration(
              labelText: 'Giới tính',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: 'Nam', child: Text('Nam')),
              DropdownMenuItem(value: 'Nữ', child: Text('Nữ')),
            ],
            onChanged: (v) => setState(() => _gender = v!),
          ),
          const SizedBox(height: 12),

          _input(_phoneController, 'Số điện thoại'),
          const SizedBox(height: 12),

          _input(_cccdController, 'CCCD / CMND'),
          const SizedBox(height: 12),

          _input(_provinceController, 'Địa chỉ / Tỉnh thành'),
          const SizedBox(height: 12),

          /// 🔽 CHUYÊN KHOA
          DropdownButtonFormField<String>(
            value: _selectedSpecialty,
            decoration: const InputDecoration(
              labelText: 'Chuyên khoa',
              border: OutlineInputBorder(),
            ),
            items: _specialties
                .map(
                  (e) => DropdownMenuItem(
                value: e,
                child: Text(e),
              ),
            )
                .toList(),
            onChanged: (v) => setState(() => _selectedSpecialty = v),
          ),
          const SizedBox(height: 12),

          /// 🔽 HÌNH THỨC NHẬP VIỆN
          DropdownButtonFormField<AdmissionType>(
            value: _admissionType,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.normal,
              color: Colors.black,
            ),
            decoration: const InputDecoration(
              labelText: 'Hình thức nhập viện',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(
                value: AdmissionType.voluntary,
                child: Text('Tự nguyện'),
              ),
              DropdownMenuItem(
                value: AdmissionType.doctorRequest,
                child: Text('Yêu cầu của bác sĩ'),
              ),
            ],
            onChanged: (v) => setState(() => _admissionType = v!),
          ),
          const SizedBox(height: 12),

          _dateField(
            'Ngày dự kiến nhập viện',
            _admissionDate,
                () => _pickDate(
              first: DateTime.now(),
              onPick: (d) => setState(() => _admissionDate = d),
            ),
          ),
          const SizedBox(height: 12),

          _input(_emergencyNameController, 'Họ tên người liên hệ'),
          const SizedBox(height: 12),

          /// 🔽 QUAN HỆ
          DropdownButtonFormField<String>(
            value: _selectedRelation,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.normal,
              color: Colors.black,
            ),
            decoration: const InputDecoration(
              labelText: 'Quan hệ',
              border: OutlineInputBorder(),
            ),
            items: _relations
                .map(
                  (e) => DropdownMenuItem(
                value: e,
                child: Text(e),
              ),
            )
                .toList(),
            onChanged: (v) => setState(() => _selectedRelation = v!),
          ),

          if (_selectedRelation == 'Khác') ...[
            const SizedBox(height: 12),
            _input(_otherRelationController, 'Nhập quan hệ'),
          ],

          const SizedBox(height: 12),

          TextField(
            controller: _reasonController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Lý do nhập viện',
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: _submit,
              child: const Text('Tiếp tục'),
            ),
          ),
        ],
      ),
    );
  }

  // ================== TAB LỊCH SỬ ==================
  Widget _buildHistoryTab() {
    return Column(
      children: [
        TabBar(
          controller: historyTab,
          tabs: const [
            Tab(text: 'Chờ xác nhận'),
            Tab(text: 'Đã xác nhận'),
            Tab(text: 'Đã huỷ'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: historyTab,
            children: [
              _historyList(AdmissionStatus.pending),
              _historyList(AdmissionStatus.confirmed),
              _historyList(AdmissionStatus.cancelled),
            ],
          ),
        ),
      ],
    );
  }

  Widget _historyList(AdmissionStatus status) {
    return StreamBuilder<List<Admission>>(
      stream: AdmissionStorage.streamByStatus(
        userId: _userId,
        status: status,
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final list = snapshot.data!;
        if (list.isEmpty) {
          return const Center(child: Text('Không có dữ liệu'));
        }

        return ListView.builder(
          itemCount: list.length,
          itemBuilder: (_, i) => _admissionCard(list[i]),
        );
      },
    );
  }

  Widget _admissionCard(Admission a) {
    return Card(
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AdmissionDetailScreen(admissionId: a.id!),
            ),
          );
        },
        title: Text(a.fullName),
        subtitle: Text('${a.gender} • ${a.province}'),
        trailing: _statusChip(a.status),
      ),
    );
  }

  Widget _statusChip(AdmissionStatus status) {
    final map = {
      AdmissionStatus.pending: ('Chờ xác nhận', Colors.orange),
      AdmissionStatus.confirmed: ('Đã xác nhận', Colors.green),
      AdmissionStatus.cancelled: ('Đã huỷ', Colors.red),
    };
    final data = map[status]!;
    return Chip(
      label: Text(data.$1),
      backgroundColor: data.$2.withOpacity(0.15),
      labelStyle: TextStyle(color: data.$2),
    );
  }

  Widget _input(TextEditingController c, String label) {
    return TextField(
      controller: c,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
    );
  }

  Widget _dateField(String label, DateTime? value, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        child: Text(
          value == null
              ? 'Chọn ngày'
              : '${value.day}/${value.month}/${value.year}',
        ),
      ),
    );
  }
}
