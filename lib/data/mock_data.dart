import 'package:flutter/material.dart';

/// =======================================================
/// DANH SÁCH BÁC SĨ THEO CHUYÊN KHOA
/// =======================================================
final Map<String, List<String>> doctorsBySpecialty = {
  "Tim mạch": [
    "GS.TS.BS Phạm Mạnh Hùng",
    "GS.TS.BS Nguyễn Lân Việt",
    "GS.TS.BS Đặng Vạn Phước",
    "GS.TS.BS Võ Thành Nhân",
    "PGS.TS.BS Nguyễn Hữu Ước",
    "TS.BS Huỳnh Văn Minh",
    "TS.BS Trương Quang Bình",
    "BSCKII Nguyễn Văn Dũng",
    "PGS.TS.BS Lê Thị Kim Thanh",
    "TS.BS Phạm Nguyễn Vinh",
  ],
  "Ngoại khoa": [
    "GS.TS.BS Trần Bình Giang",
    "GS.TS.BS Nguyễn Anh Tuấn",
    "GS.TS.BS Nguyễn Gia Bình",
    "GS.TS.BS Lê Ngọc Thành",
    "GS.TS.BS Trịnh Hồng Sơn",
    "PGS.TS.BS Nguyễn Duy Thắng",
    "TS.BS Nguyễn Hoàng Bắc",
    "PGS.TS.BS Phạm Văn Phú",
    "TS.BS Nguyễn Quốc Thái",
    "BSCKII Lê Văn Thành",
  ],
  "Sản – Phụ khoa": [
    "GS.TS.BS Nguyễn Viết Tiến",
    "GS.TS.BS Vũ Bá Quyết",
    "GS.TS.BS Trần Danh Cường",
    "GS.TS.BS Nguyễn Đức Hinh",
    "PGS.TS.BS Phạm Bá Nha",
    "TS.BS Lê Thị Thu Hà",
    "TS.BS Hồ Mạnh Tường",
    "BSCKII Nguyễn Thanh Hà",
    "PGS.TS.BS Nguyễn Duy Ánh",
    "TS.BS Trần Quốc Thịnh",
  ],
  "Nhi khoa": [
    "PGS.TS.BS Nguyễn Tiến Dũng",
    "GS.TS.BS Nguyễn Thanh Liêm",
    "GS.TS.BS Lê Thanh Hải",
    "PGS.TS.BS Trần Quang Trung",
    "TS.BS Nguyễn Trí Dũng",
    "TS.BS Phạm Ngọc Toàn",
    "PGS.TS.BS Nguyễn Thị Việt Hà",
    "BSCKII Lê Thị Kim Chung",
    "TS.BS Nguyễn Quốc Hùng",
    "PGS.TS.BS Phạm Văn Dem",
  ],
  "Ung bướu": [
    "GS.TS.BS Mai Trọng Khoa",
    "GS.TS.BS Nguyễn Bá Đức",
    "GS.TS.BS Bùi Diệu",
    "PGS.TS.BS Nguyễn Tuyết Mai",
    "TS.BS Trần Văn Thuấn",
    "TS.BS Nguyễn Văn Hiếu",
    "PGS.TS.BS Phạm Cẩm Phương",
    "TS.BS Lê Văn Quảng",
    "BSCKII Nguyễn Thị Thu Hương",
    "TS.BS Trần Đình Giang",
  ],
  "Tai – Mũi – Họng": [
    "GS.TS.BS Trần Văn Khoa",
    "GS.TS.BS Nguyễn Thanh Thủy",
    "PGS.TS.BS Phạm Kiên Hữu",
    "TS.BS Trần Thị Minh Hòa",
    "PGS.TS.BS Lê Công Định",
    "TS.BS Nguyễn Thị Thu Hiền",
    "BSCKII Nguyễn Văn Thành",
    "TS.BS Phạm Quốc Hùng",
    "PGS.TS.BS Trần Anh Tuấn",
    "TS.BS Lê Văn Minh",
  ],
  "Nhãn khoa": [
    "GS.TS.BS Phạm Thị Minh Châu",
    "GS.TS.BS Nguyễn Chí Dũng",
    "GS.TS.BS Trần An",
    "PGS.TS.BS Đỗ Tấn",
    "TS.BS Huỳnh Văn Bảy",
    "PGS.TS.BS Nguyễn Thị Thu Hiền",
    "TS.BS Võ Quang Minh",
    "BSCKII Phạm Hồng Sơn",
    "TS.BS Nguyễn Quốc Anh",
    "PGS.TS.BS Trần Thị Hoàng Oanh",
  ],
  "Thần kinh – Đột quỵ": [
    "GS.TS.BS Lê Văn Thính",
    "GS.TS.BS Nguyễn Văn Chương",
    "PGS.TS.BS Nguyễn Đức Thuận",
    "TS.BS Phạm Huy Hùng",
    "PGS.TS.BS Trần Công Duy",
    "TS.BS Nguyễn Thị Kim Oanh",
    "BSCKII Lê Văn Tuấn",
    "TS.BS Trần Quốc Tuấn",
    "PGS.TS.BS Võ Văn Tân",
    "TS.BS Nguyễn Thanh Bình",
  ],
};

/// =======================================================
/// THÔNG TIN CHUYÊN KHOA (CHO ICON ℹ)
/// =======================================================
// ================== THÔNG TIN CHI TIẾT CHUYÊN KHOA ==================
final Map<String, Map<String, String>> specialtyInfo = {
  'Tim mạch': {
    'description':
    'Chuyên khoa Tim mạch thực hiện khám, chẩn đoán và điều trị các bệnh lý liên quan đến tim và hệ mạch máu.',
    'note':
    'Tiếp nhận bệnh nhân có các triệu chứng: đau ngực, hồi hộp, đánh trống ngực, khó thở, tăng huyết áp, rối loạn nhịp tim.\n'
        'Khám và theo dõi các bệnh lý như: tăng huyết áp, suy tim, bệnh mạch vành, bệnh van tim.\n'
        'Phù hợp cho bệnh nhân cần tái khám định kỳ hoặc có chỉ định từ bác sĩ chuyên khoa.',
  },

  'Ngoại khoa': {
    'description':
    'Chuyên khoa Ngoại khoa khám và điều trị các bệnh lý cần can thiệp thủ thuật hoặc phẫu thuật.',
    'note':
    'Tiếp nhận các bệnh lý ngoại khoa tổng quát: u bướu lành tính, thoát vị, trĩ, áp-xe, chấn thương phần mềm.\n'
        'Chỉ định phẫu thuật hoặc theo dõi trước – sau mổ.\n'
        'Người bệnh nên mang theo hồ sơ y tế, kết quả siêu âm, X-quang (nếu có).',
  },

  'Sản – Phụ khoa': {
    'description':
    'Chuyên khoa Sản – Phụ khoa khám và theo dõi sức khỏe sinh sản nữ giới.',
    'note':
    'Khám thai định kỳ, theo dõi thai kỳ và tư vấn chăm sóc trước sinh.\n'
        'Khám và điều trị các bệnh phụ khoa: viêm nhiễm, rối loạn kinh nguyệt, u xơ tử cung.\n'
        'Chỉ tiếp nhận bệnh nhân nữ. Không áp dụng cho cấp cứu sản khoa.',
  },

  'Nhi khoa': {
    'description':
    'Chuyên khoa Nhi khoa khám và điều trị các bệnh lý ở trẻ em.',
    'note':
    'Tiếp nhận trẻ từ sơ sinh đến 15 tuổi.\n'
        'Khám các bệnh thường gặp: sốt, ho, viêm hô hấp, rối loạn tiêu hóa, dị ứng.\n'
        'Phụ huynh cần mang theo sổ tiêm chủng và hồ sơ khám bệnh trước đó (nếu có).',
  },

  'Ung bướu': {
    'description':
    'Chuyên khoa Ung bướu thực hiện khám, chẩn đoán và theo dõi điều trị các bệnh lý ung thư.',
    'note':
    'Khám sàng lọc ung thư, tư vấn nguy cơ và theo dõi sau điều trị.\n'
        'Tiếp nhận bệnh nhân tái khám hoặc có kết quả xét nghiệm, chẩn đoán hình ảnh liên quan.\n'
        'Không áp dụng cho các trường hợp cấp cứu hoặc cần can thiệp ngay.',
  },

  'Tai – Mũi – Họng': {
    'description':
    'Chuyên khoa Tai – Mũi – Họng khám và điều trị các bệnh lý vùng tai, mũi, họng.',
    'note':
    'Tiếp nhận bệnh nhân có triệu chứng: đau tai, ù tai, nghẹt mũi, viêm xoang, viêm họng, khàn tiếng.\n'
        'Khám cho cả người lớn và trẻ em.\n'
        'Không áp dụng cho cấp cứu chảy máu nhiều hoặc chấn thương nặng.',
  },

  'Nhãn khoa': {
    'description':
    'Chuyên khoa Nhãn khoa khám và điều trị các bệnh lý về mắt.',
    'note':
    'Khám các tật khúc xạ: cận, viễn, loạn thị.\n'
        'Theo dõi và điều trị các bệnh lý: viêm kết mạc, khô mắt, đục thủy tinh thể.\n'
        'Không tiếp nhận cấp cứu chấn thương mắt nghiêm trọng.',
  },

  'Thần kinh – Đột quỵ': {
    'description':
    'Chuyên khoa Thần kinh khám và điều trị các bệnh lý liên quan đến hệ thần kinh.',
    'note':
    'Khám các triệu chứng: đau đầu kéo dài, chóng mặt, tê yếu tay chân, rối loạn giấc ngủ.\n'
        'Theo dõi và tái khám cho bệnh nhân sau đột quỵ.\n'
        'Không áp dụng cho các trường hợp đột quỵ cấp – cần cấp cứu ngay.',
  },
};

/// =======================================================
/// KHUNG GIỜ
/// =======================================================
const List<String> morningSlots = [
  '06:30 - 07:30',
  '07:30 - 08:30',
  '08:30 - 09:30',
  '09:30 - 10:30',
  '10:30 - 11:30',
];

const List<String> afternoonSlots = [
  '13:00 - 14:00',
  '14:00 - 15:00',
  '15:00 - 16:00',
];

/// =======================================================
/// THỨ TRONG TUẦN (PHẢI KHỚP DateTime.weekday)
/// =======================================================
final List<String> weekdays = [
  'Thứ 2',
  'Thứ 3',
  'Thứ 4',
  'Thứ 5',
  'Thứ 6',
  'Thứ 7',
  'Chủ nhật',
];

/// =======================================================
/// GIỜ KHÁM THEO THỨ → BUỔI → GIỜ
/// =======================================================
final Map<String, Map<String, List<String>>> timeSlotsByDay = {
  'Thứ 2': {
    'Buổi sáng': morningSlots,
    'Buổi chiều': afternoonSlots,
  },
  'Thứ 3': {
    'Buổi sáng': morningSlots,
    'Buổi chiều': afternoonSlots,
  },
  'Thứ 4': {
    'Buổi sáng': morningSlots,
    'Buổi chiều': afternoonSlots,
  },
  'Thứ 5': {
    'Buổi sáng': morningSlots,
    'Buổi chiều': afternoonSlots,
  },
  'Thứ 6': {
    'Buổi sáng': morningSlots,
    'Buổi chiều': afternoonSlots,
  },
  'Thứ 7': {
    'Buổi sáng': morningSlots.take(3).toList(),
  },
  'Chủ nhật': {
    'Buổi sáng': ['07:30 - 08:30', '08:30 - 09:30'],
  },
};

/// =======================================================
/// TẠO LỊCH KHÁM CHO BÁC SĨ
/// =======================================================
/// Cấu trúc:
/// Bác sĩ → Thứ → Buổi → Giờ
Map<String, Map<String, Map<String, List<String>>>> generateDoctorSchedule(
    List<String> doctors,
    ) {
  final Map<String, Map<String, Map<String, List<String>>>> schedule = {};

  for (int i = 0; i < doctors.length; i++) {
    final doctor = doctors[i];
    final mainDay = weekdays[i % 5]; // Thứ 2 → Thứ 6

    schedule[doctor] = {
      mainDay: timeSlotsByDay[mainDay]!,
    };

    // 20% bác sĩ làm thêm Thứ 7
    if (i % 5 == 0) {
      schedule[doctor]!['Thứ 7'] = timeSlotsByDay['Thứ 7']!;
    }

    // Ít bác sĩ làm Chủ nhật
    if (i % 9 == 0) {
      schedule[doctor]!['Chủ nhật'] = timeSlotsByDay['Chủ nhật']!;
    }
  }

  return schedule;
}

/// =======================================================
/// 🔥 LỊCH KHÁM THEO:
/// CHUYÊN KHOA → BÁC SĨ → THỨ → BUỔI → GIỜ
/// =======================================================
final Map<String, Map<String, Map<String, Map<String, List<String>>>>>
doctorSchedulesBySpecialty = {
  for (var entry in doctorsBySpecialty.entries)
    entry.key: generateDoctorSchedule(entry.value),
};

/// ================== NGÀY LỄ / TẾT / NGÀY NGHỈ ==================
/// Format: DateTime(year, month, day)
final List<DateTime> holidayDates = [
  DateTime(2026, 1, 1),
  DateTime(2026, 2, 16),
  DateTime(2026, 2, 17),
  DateTime(2026, 2, 18),
  DateTime(2026, 2, 19),
  DateTime(2026, 2, 20),
  DateTime(2026, 2, 21),
  DateTime(2026, 4, 28),
  DateTime(2026, 4, 30),
  DateTime(2026, 5, 1),
  DateTime(2026, 9, 2),
];


