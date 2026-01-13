import 'package:flutter/material.dart';
import '../models/patient.dart';
import '../services/patient_storage.dart';
import 'specialty_screen.dart';

class PatientProfileScreen extends StatefulWidget {
  final bool isSelectMode;

  const PatientProfileScreen({
    super.key,
    required this.isSelectMode,
  });

  @override
  State<PatientProfileScreen> createState() => _PatientProfileScreenState();
}

class _PatientProfileScreenState extends State<PatientProfileScreen> {
  bool _loading = true;
  List<Patient> _patients = [];

  @override
  void initState() {
    super.initState();
    _loadPatients();
  }

  Future<void> _loadPatients() async {
    final list = await PatientStorage.getAllPatients();
    if (!mounted) return;
    setState(() {
      _patients = list;
      _loading = false;
    });
  }

  Future<void> _openForm({Patient? patient}) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _PatientForm(patient: patient),
      ),
    );
    _loadPatients();
  }

  void _selectPatient(Patient patient) {
    if (!widget.isSelectMode) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SpecialtyScreen(patient: patient),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isSelectMode
              ? 'Chọn hồ sơ đặt khám'
              : 'Hồ sơ bệnh nhân',
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(),
        child: const Icon(Icons.add),
      ),
      body: _patients.isEmpty
          ? const Center(child: Text('Chưa có hồ sơ bệnh nhân'))
          : ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _patients.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final p = _patients[index];
          return ListTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.grey.shade300),
            ),
            title: Text(
              p.fullName,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text('${p.gender} • ${p.province}'),
            trailing: widget.isSelectMode
                ? const Icon(Icons.chevron_right)
                : IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => _openForm(patient: p),
            ),
            onTap: () => _selectPatient(p),
          );
        },
      ),
    );
  }
}

/// =================================================================
/// ======================== FORM THÊM / SỬA ========================
/// =================================================================

class _PatientForm extends StatefulWidget {
  final Patient? patient;

  const _PatientForm({this.patient});

  @override
  State<_PatientForm> createState() => _PatientFormState();
}

class _PatientFormState extends State<_PatientForm> {
  final _fullName = TextEditingController();
  final _email = TextEditingController();
  final _address = TextEditingController();
  final _province = TextEditingController();

  DateTime? _dob;
  String _gender = 'Nam';
  String _nationality = 'Việt Nam';
  String _occupation = 'Nhân viên văn phòng';

  final List<String> _occupations = [
    'Nhân viên văn phòng',
    'Học sinh / Sinh viên',
    'Công nhân',
    'Kinh doanh',
    'Nội trợ',
    'Nghỉ hưu',
    'Khác',
  ];

  @override
  void initState() {
    super.initState();
    final p = widget.patient;
    if (p != null) {
      _fullName.text = p.fullName;
      _email.text = p.email;
      _address.text = p.address;
      _province.text = p.province;
      _dob = p.dateOfBirth;
      _gender = p.gender;
      _nationality = p.nationality;
      _occupation = p.occupation;
    }
  }

  @override
  void dispose() {
    _fullName.dispose();
    _email.dispose();
    _address.dispose();
    _province.dispose();
    super.dispose();
  }

  Future<void> _pickDob() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _dob ?? DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (d != null) setState(() => _dob = d);
  }

  Future<void> _save() async {
    if (_dob == null ||
        _fullName.text.trim().isEmpty ||
        _province.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập đầy đủ thông tin bắt buộc')),
      );
      return;
    }

    await PatientStorage.save(
      Patient(
        id: widget.patient?.id,
        fullName: _fullName.text.trim(),
        dateOfBirth: _dob!,
        gender: _gender,
        nationality: _nationality,
        occupation: _occupation,
        email: _email.text.trim(),
        address: _address.text.trim(),
        province: _province.text.trim(),
      ),
    );

    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hồ sơ bệnh nhân')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: _fullName,
              decoration: const InputDecoration(labelText: 'Họ tên *'),
            ),
            const SizedBox(height: 12),

            InkWell(
              onTap: _pickDob,
              child: InputDecorator(
                decoration: const InputDecoration(labelText: 'Ngày sinh *'),
                child: Text(
                  _dob == null
                      ? 'Chọn ngày sinh'
                      : '${_dob!.day}/${_dob!.month}/${_dob!.year}',
                ),
              ),
            ),
            const SizedBox(height: 12),

            DropdownButtonFormField<String>(
              value: _gender,
              items: const [
                DropdownMenuItem(value: 'Nam', child: Text('Nam')),
                DropdownMenuItem(value: 'Nữ', child: Text('Nữ')),
                DropdownMenuItem(value: 'Khác', child: Text('Khác')),
              ],
              onChanged: (v) => setState(() => _gender = v!),
              decoration: const InputDecoration(labelText: 'Giới tính'),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _email,
              decoration: const InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _address,
              decoration: const InputDecoration(labelText: 'Địa chỉ'),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _province,
              decoration:
              const InputDecoration(labelText: 'Tỉnh / Thành phố *'),
            ),
            const SizedBox(height: 12),

            DropdownButtonFormField<String>(
              value: _occupation,
              items: _occupations
                  .map(
                    (o) => DropdownMenuItem(value: o, child: Text(o)),
              )
                  .toList(),
              onChanged: (v) => setState(() => _occupation = v!),
              decoration: const InputDecoration(labelText: 'Nghề nghiệp'),
            ),
            const SizedBox(height: 12),

            TextField(
              decoration: const InputDecoration(labelText: 'Quốc gia'),
              controller: TextEditingController(text: _nationality),
              onChanged: (v) => _nationality = v,
            ),
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _save,
                child: const Text('Lưu hồ sơ'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
