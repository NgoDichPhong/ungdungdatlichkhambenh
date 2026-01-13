import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/patient.dart';
import 'time_slot_screen.dart';

class SelectDateScreen extends StatefulWidget {
  final Patient patient;
  final String specialty;

  const SelectDateScreen({
    super.key,
    required this.patient,
    required this.specialty,
  });

  @override
  State<SelectDateScreen> createState() => _SelectDateScreenState();
}

class _SelectDateScreenState extends State<SelectDateScreen> {
  DateTime currentMonth = DateTime.now();
  DateTime? selectedDate;

  final DateTime today = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
  );

  /// ===== NGÀY LỄ / TẾT =====
  bool isHoliday(DateTime date) {
    return holidayDates.any((d) => isSameDay(d, date));
  }

  /// ===== CHUYÊN KHOA CÓ LỊCH KHÔNG =====
  bool specialtyHasSchedule(DateTime date) {
    final weekdayName = weekdays[date.weekday - 1];
    final doctors =
        doctorSchedulesBySpecialty[widget.specialty] ?? {};

    for (final entry in doctors.entries) {
      final schedule = entry.value[weekdayName];
      if (schedule != null && schedule.isNotEmpty) {
        return true;
      }
    }
    return false;
  }

  /// ===== DANH SÁCH NGÀY + Ô TRỐNG =====
  List<DateTime?> _daysInMonth(DateTime month) {
    final firstDay = DateTime(month.year, month.month, 1);
    final lastDay = DateTime(month.year, month.month + 1, 0);

    final startOffset = firstDay.weekday % 7;
    List<DateTime?> days = [];

    for (int i = 0; i < startOffset; i++) {
      days.add(null);
    }

    for (int i = 1; i <= lastDay.day; i++) {
      days.add(DateTime(month.year, month.month, i));
    }

    return days;
  }

  @override
  Widget build(BuildContext context) {
    final days = _daysInMonth(currentMonth);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chọn ngày khám'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),

          /// ===== THÁNG =====
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left),
                onPressed: () {
                  setState(() {
                    currentMonth =
                        DateTime(currentMonth.year, currentMonth.month - 1);
                    selectedDate = null;
                  });
                },
              ),
              Text(
                'Tháng ${currentMonth.month} - ${currentMonth.year}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () {
                  setState(() {
                    currentMonth =
                        DateTime(currentMonth.year, currentMonth.month + 1);
                    selectedDate = null;
                  });
                },
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// ===== THỨ =====
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Text('CN'),
              Text('T2'),
              Text('T3'),
              Text('T4'),
              Text('T5'),
              Text('T6'),
              Text('T7'),
            ],
          ),

          const SizedBox(height: 8),

          /// ===== LỊCH =====
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: days.length,
              itemBuilder: (_, index) {
                final day = days[index];

                if (day == null) {
                  return const SizedBox.shrink();
                }

                final isPast = day.isBefore(today);
                final isSunday = day.weekday == DateTime.sunday;
                final holiday = isHoliday(day);

                final canBook = !isPast &&
                    !isSunday &&
                    !holiday &&
                    specialtyHasSchedule(day);

                final isSelected =
                    selectedDate != null && isSameDay(day, selectedDate!);

                Color bgColor = Colors.grey.shade300;
                Color textColor = Colors.grey;

                if (holiday) {
                  bgColor = Colors.orange.shade200;
                  textColor = Colors.deepOrange;
                } else if (isSelected) {
                  bgColor = Colors.green;
                  textColor = Colors.white;
                } else if (canBook) {
                  bgColor = Colors.blue;
                  textColor = Colors.white;
                }

                return GestureDetector(
                  onTap:
                  canBook ? () => setState(() => selectedDate = day) : null,
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${day.day}',
                          style: TextStyle(
                            color: textColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (holiday)
                          const Text(
                            'Ngày lễ',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.deepOrange,
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          /// ===== HƯỚNG DẪN =====
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 4,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                      children: [
                        const TextSpan(text: 'Vui lòng bấm chọn ngày có '),
                        TextSpan(
                          text: 'màu xanh dương',
                          style: const TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const TextSpan(text: ' để đặt khám.'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// ===== GHI CHÚ =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _noteItem(Colors.blue, 'Ngày có thể chọn'),
                _noteItem(Colors.green, 'Ngày đang chọn'),
                _noteItem(Colors.orange.shade200, 'Ngày nghỉ / Lễ / Tết'),
                _noteItem(
                    Colors.grey.shade300, 'Ngày ngoài vùng đăng ký khám'),
              ],
            ),
          ),

          /// ===== TIẾP TỤC =====
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: selectedDate == null
                    ? null
                    : () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => TimeSlotScreen(
                        patient: widget.patient,
                        specialty: widget.specialty,
                        date: selectedDate!,
                      ),
                    ),
                  );
                },
                child: const Text('Tiếp tục'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// ===== HELPER =====
bool isSameDay(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

Widget _noteItem(Color color, String text) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(fontSize: 13),
        ),
      ],
    ),
  );
}
