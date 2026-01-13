import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/patient.dart';
import 'booking_confirm_screen.dart';

class TimeSlotScreen extends StatefulWidget {
  final Patient patient;
  final String specialty;
  final DateTime date;

  const TimeSlotScreen({
    super.key,
    required this.patient,
    required this.specialty,
    required this.date,
  });

  @override
  State<TimeSlotScreen> createState() => _TimeSlotScreenState();
}

class _TimeSlotScreenState extends State<TimeSlotScreen> {
  String? selectedTime;
  String selectedSession = 'Buổi sáng';

  @override
  void initState() {
    super.initState();

    if (_isToday(widget.date) && _isAfternoon()) {
      selectedSession = 'Buổi chiều';
    }
  }

  @override
  Widget build(BuildContext context) {
    final weekdayName = weekdays[widget.date.weekday - 1];

    final bool morningDisabled =
        _isToday(widget.date) && _isAfternoon();

    /// 🔥 GIỜ CHUNG + DANH SÁCH BÁC SĨ
    final Map<String, List<String>> slotDoctorMap =
    _buildSlotDoctorMap(
      specialty: widget.specialty,
      weekday: weekdayName,
      session: selectedSession,
    );

    final slots = slotDoctorMap.keys.toList()..sort();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chọn Khung Giờ Khám'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ===== THÔNG TIN =====
            Text(
              '${widget.date.day}/${widget.date.month}/${widget.date.year} - $weekdayName',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Bệnh nhân: ${widget.patient.fullName}',
              style: const TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 20),

            /// ===== CHỌN BUỔI =====
            Row(
              children: [
                _sessionChip(
                  'Buổi sáng',
                  disabled: morningDisabled,
                ),
                const SizedBox(width: 12),
                _sessionChip('Buổi chiều'),
              ],
            ),

            const SizedBox(height: 16),

            /// ===== GIỜ KHÁM =====
            if (slots.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'Không có ca khám cho buổi này',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: slots.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 3,
                ),
                itemBuilder: (_, index) {
                  final time = slots[index];
                  final isSelected = selectedTime == time;

                  return GestureDetector(
                    onTap: () {
                      setState(() => selectedTime = time);
                      _showDoctorPicker(
                        time,
                        slotDoctorMap[time]!,
                      );
                    },
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? Colors.blue
                              : Colors.blue.shade200,
                          width: 1.5,
                        ),
                        color: isSelected
                            ? Colors.blue.shade50
                            : Colors.white,
                      ),
                      child: Text(
                        time,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  /// ===== BOTTOM SHEET CHỌN BÁC SĨ =====
  void _showDoctorPicker(String time, List<String> doctors) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Chọn bác sĩ ($time)',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...doctors.map(
                (doctor) => ListTile(
              leading: const Icon(Icons.person_outline),
              title: Text(doctor),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BookingConfirmScreen(
                      patient: widget.patient,
                      specialty: widget.specialty,
                      doctor: doctor,
                      date: widget.date,
                      session: selectedSession,
                      time: time,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// ===== GOM GIỜ CHUNG =====
  Map<String, List<String>> _buildSlotDoctorMap({
    required String specialty,
    required String weekday,
    required String session,
  }) {
    final Map<String, List<String>> result = {};

    final doctors =
        doctorSchedulesBySpecialty[specialty] ?? {};

    for (final entry in doctors.entries) {
      final doctorName = entry.key;
      final slots =
          entry.value[weekday]?[session] ?? [];

      for (final time in slots) {
        result.putIfAbsent(time, () => []);
        result[time]!.add(doctorName);
      }
    }

    return result;
  }

  /// ===== SESSION CHIP =====
  Widget _sessionChip(String session, {bool disabled = false}) {
    final selected = selectedSession == session;

    return ChoiceChip(
      label: Text(
        session,
        style: TextStyle(
          color: disabled ? Colors.grey : Colors.black,
        ),
      ),
      selected: selected,
      selectedColor: session == 'Buổi sáng'
          ? Colors.green.shade200
          : Colors.orange.shade200,
      onSelected: disabled
          ? null
          : (v) {
        if (!v) return;
        setState(() {
          selectedSession = session;
          selectedTime = null;
        });
      },
    );
  }

  /// ===== HELPER =====
  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  bool _isAfternoon() {
    return DateTime.now().hour >= 12;
  }
}
