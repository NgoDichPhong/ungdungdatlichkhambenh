class SupportSection {
  final String title;
  final List<String> steps;

  SupportSection({
    required this.title,
    required this.steps,
  });
}

class SupportProcess {
  final String listTitle;
  final String detailTitle;
  final List<SupportSection> sections;

  SupportProcess({
    required this.listTitle,
    required this.detailTitle,
    required this.sections,
  });
}

final List<SupportProcess> supportProcesses = [
  SupportProcess(
    listTitle:
    'Hướng dẫn đồng bộ số hồ sơ người bệnh trên ứng dụng di động',
    detailTitle: 'Đồng bộ số hồ sơ',
    sections: [
      SupportSection(
        title: 'ĐÃ KHÁM TẠI BỆNH VIỆN: NHỚ SỐ HỒ SƠ',
        steps: [
          'Chọn Hồ sơ sức khỏe',
          'Chọn Liên kết hồ sơ',
          'Chọn Đã từng khám',
          'Chọn Nhập số hồ sơ (hay còn gọi là mã người bệnh, xem số hồ sơ trên toa thuốc)',
          'Chọn Tìm',
          'Nhập số điện thoại để xác thực OTP',
          'Chọn Xác nhận',
          'Nhập mã OTP (mã được gửi về số điện thoại của số hồ sơ)',
          'Chọn Xác nhận',
          'Hoàn tất đồng bộ số hồ sơ',
        ],
      ),
      SupportSection(
        title: 'ĐÃ KHÁM TẠI BỆNH VIỆN: QUÊN SỐ HỒ SƠ',
        steps: [
          'Chọn Hồ sơ sức khỏe',
          'Chọn Liên kết hồ sơ',
          'Chọn Đã từng khám',
          'Chọn Quên số hồ sơ',
          'Nhập chính xác thông tin đã đăng ký khám tại bệnh viện',
          'Chọn Tìm hồ sơ',
          'Chọn số hồ sơ đúng thông tin',
          'Nhập số điện thoại của số hồ sơ để xác thực OTP',
          'Chọn Xác nhận',
          'Nhập mã OTP (mã được gửi về số điện thoại của hồ sơ)',
          'Chọn Xác nhận',
          'Hoàn tất đồng bộ số hồ sơ',
        ],
      ),
      SupportSection(
        title: 'CHƯA KHÁM TẠI BỆNH VIỆN',
        steps: [
          'Chọn Đặt khám',
          'Chọn Thêm hồ sơ mới',
          'Chọn Chưa từng khám, tạo số hồ sơ mới',
          'Điền đầy đủ, chính xác các thông tin',
          'Chọn Xác nhận',
          'Hoàn tất tạo hồ sơ tạm',
          'Khi người bệnh vào khám tại bệnh viện sẽ được cấp số hồ sơ thay cho số hồ sơ tạm',
        ],
      ),
    ],
  ),

  SupportProcess(
    listTitle: 'Hướng dẫn quy trình đặt khám',
    detailTitle: 'Quy trình đặt khám',
    sections: [
      SupportSection(
        title: 'ĐẶT KHÁM',
        steps: [
          'Chọn Đặt khám',
          'Thông tin người bệnh:',
          'Chọn số hồ sơ',
          'Hoặc Thêm người bệnh (Xem quy trình Đồng bộ số hồ sơ người bệnh)',
          'Chọn hình thức đặt khám: Theo chuyên khoa, Theo ngày, Theo bác sĩ',
          'Thông tin khám:',
          'Chọn chuyeen khoa, bác sĩ, ngày khám, giờ khám',
          'Có hay không có Bảo hiểm y tế/Bảo lãnh viện phí',
          'Lưu ý:',
          'Vui lòng đọc kỹ Ghi chú để chọn chuyên khoa và bác sĩ phù hợp với độ tuối và nhóm bệnh',
          'Thời gian đang ký:',
          'Đăng ký trong ngày: từ 07h00 đến 16h00 (thứ 2 đến thứ 6) và 07h00 đến 12h00 (thứ 7)',
          'Đăng ký trước ngày: trước 22h00 và không quá 90 ngày',
        ],
      ),
      SupportSection(
        title: 'THANH TOÁN PHÍ KHÁM',
        steps: [
          'Chọn Phương thức thanh toán: Thẻ khám bệnh của bệnh viện Đại Học Y Dược TPHCM, Ví điện tử MoMo, Ứng dụng Mobile Banking, Thẻ nội địa và tài khoản ngân hàng, Thẻ thanh toán quốc tế, Mã QR (Ví điện tử và ứng dụng hỗ trợ quét mã).',
          'Kiểm tra tổng chi phí thanh toán (Phí khám và phí thanh toán)',
          'Nhập thông tin để tiến hành thanh toán.',
          'Lưu Ý:',
          'Thanh toán bằng thẻ khám bệnh của Bệnh viện Đại học Y Dược TPHCM bạn sẽ không mất phí thanh toán. Vui lòng đăng ký chức năng thanh toán trực tuyển tại các chi nhánhVietinbank trong cả nước hoặc trực tiếp tại Bệnh viện.',
        ],
      ),
      SupportSection(
        title: 'KIỂM TRA PHIẾU KHÁM',
        steps: [
          'Sau khi thanh toán thành công, Phiếu khám điện tứ được lưu trên ứng dụng Xem phiếu khám:',
          'Chọn Lịch sử đặt khám',
          'Chọn số hồ sơ người bệnh (hoặc chọn Tất cả)',
          'Chọn Đã thanh toán',
          'Hỗ trợ tải hình phiếu khám về thư viện hình ảnh trên điện thoại',
          'Lưu ý thông tin Phiếu khám:',
          'Người bệnh không BHYT: đến trực tiếp phòng khám trước giờ hẹn 15-30 phút đế xác nhận thông tin khám bệnh .',
          'Người bệnh khám BHYT: đến quầy 12,13,14 tầng trệt khu A để xác nhận bảo hiểm trước khi vào phòng khám .',
          'Người bệnh có Bảo lãnh viện phí: đến các quầy đăng ký khám bệnh để làm thủ tục trước khi vào phòng khám.',
        ],
      ),
      SupportSection(
        title: 'ĐẶT HẸN TÁI KHÁM',
        steps: [
          'Xem thông tin Toa thuốc để biết Ngày hẹn tái khám, Bác sĩ',
          'Thực hiện Quy trình Đặt khám như trên',
        ],
      ),
    ],
  ),

  SupportProcess(
    listTitle: 'Hướng dẫn hủy phiếu đặt khám',
    detailTitle: 'Hủy phiếu đặt khám',
    sections: [
      SupportSection(
        title: 'CHỌN PHIẾU KHÁM',
        steps: [
          'Vào ứng dụng Đặt Khám',
          'Chọn Lịch sử đạt khám',
          'Chọn số hồ sơ người bệnh (hoặc chọn Tât cả)',
          'Chọn Đã thanh toán',
          'Chọn phiếu khám cần hủy',
        ],
      ),
      SupportSection(
        title: 'HỦY PHIẾU TRƯỚC NGÀY KHÁM',
        steps: [
          'Bạn có thế hủy online trên ứng dụng trước 22h',
        ],
      ),
      SupportSection(
        title: 'HỦY PHIẾU TRONG NGÀY KHÁM',
        steps: [
          'Vui lòng đến Bệnh viện để được hướng dẫn hoàn tiền',
        ],
      ),
      SupportSection(
        title: 'HOÀN TIỀN',
        steps: [
          'Tiền hoàn vào đúng số tài khoản và phương thức được dùng khi thanh toán đặt khám.',
          'Hoàn lại tiền khám bệnh đã thanh toán.',
          'Phí thanh toán không được hoàn lại hoặc tùy thuộc vào phương thức thanh toán.',
          'Thời gian nhận tiền hoàn tùy theo quy định của ngân hàng phát hành thẻ bạn đang sử dụng, thông thường:',
          'Ví điện tử Momo, Ví điện tử VNPay và các ví điện tử khác (Viettel money, VTC Pay...): Tùy theo quy định của ví điện tử.',
          'Thẻ ATM nội địa/ Thẻ khám bệnh: 7-10 ngày làm việc tùy vào ngân hàng phát hành thẻ.',
          'Thẻ thanh toán quốc tế Visa/MasterCard: 15 -45 ngày làm việc tùy vào tố chức phát hành thẻ.',
        ],
      ),
    ],
  ),

  SupportProcess(
    listTitle: 'Hướng dẫn quy trình khám bệnh',
    detailTitle: 'Quy trình khám bệnh',
    sections: [
      SupportSection(
        title: 'NGƯỜI BỆNH ĐẾN BỆNH VIỆN KHÁM THEO HẸN',
        steps: [
          'Phiếu khám điện tử được lưu trên ứng dụng',
          'Chọn Lịch sử đặt khám',
          'Chọn Đã thanh toán',
          'Hỗ trợ tải hình phiếu khám về thư viện hình ảnh trên điện thoại',
          'Đến ngày khám:',
          'Người bệnh không BHYT: đến trực tiếp phòng khám trước giờ hẹn 15-30 phút để xác nhận thông tin khám bệnh',
          'Người bệnh khám BHYT: đến quầy 12,13,14 tầng trệt khu A để xác nhận bảo hiểm trước khi vào phòng khám',
          'Người bệnh có Bảo lãnh viện phí: đến các quầy đăng ký khám bệnh để làm thủ tục trước khi vào phòng khám',
        ],
      ),
      SupportSection(
        title: 'KHÁM BỆNH VÀ THỰC HIỆN CẬN LÂM SÀNG',
        steps: [
          'Người bệnh khám tại các phòng khám chuyên khoa theo sự hướng dẫn của nhân viên y tế',
          'Thanh toán Phiếu chỉ định cận lâm sàng:',
          'Thanh toán không dùng tiền mặt: Thanh toán viện phí trên ứng dụng, Mã QRCode, Thẻ khám bệnh, ...',
          'Hoặc thanh toán tại Quầy thu ngân: POS, Tiền mặt, ...',
          'Thực hiện cận lâm sàng',
          'Khi đủ kết quả cận lâm sàng, người bệnh quay lại phòng khám gặp Bác sĩ nhận toa thuốc(Trong giờ làm việc: Thứ 2 - thứ 6: 6h30-16h30, thứ 7 từ 6h30- 12h).',
          'Lưu ý: Xem Kết quả cận lâm sàng trên ứng dụng > Chọn Hồ sơ sức khỏe > Chọn Hồ sơ người bệnh > Chọn Xem kết quả cận lâm sàng ngoại trú.',
        ],
      ),
      SupportSection(
        title: 'NHẬN THUỐC',
        steps: [
          'Người bệnh có BHYT:',
          'Thực hiện kết toán BHYT tại quầy 17,18,19,20 tầng trệt khu A.',
          'Xem thông báo trên app hoặc tin nhắn điện thoại để tới đúng quầy nhận thuốc tại nhà thuốc khu B.',
          'Người bệnh không có BHYT:',
          'Đến nhà thuốc khu A hoặc khu B thanh toán tiền thuốc tại quầy hoặc trừ vào tài khoản thẻ khám bệnh (nếu có).',
          'Xem thông báo trên app hoặc tin nhắn điện thoại để tới đúng quầy nhận thuốc tại nhà thuốc khu A hoặc khu B.',
          'Người bệnh có Bảo lãnh viện phí:',
          'Thực hiện thanh toán và lãnh thuốc tương ứng với đối tượng có BHYT hay không có BHYT như trên.',
          'Thực hiện kết toán bảo hiểm tại Phòng Bảo lãnh viện phí tầng trệt khu A.',
          'Lưu ý: Xem Toa thuốc trên ứng dụng > Chọn Hồ sơ sức khỏe > Chọn Hồ sơ người bệnh > Chọn Xem Hồ sơ sức khỏe.',
        ],
      ),
    ],
  ),

  SupportProcess(
    listTitle: 'Hướng dẫn thanh toán đơn thuốc trên ứng dụng',
    detailTitle: 'Thanh toán đơn thuốc',
    sections: [
      SupportSection(
        title: 'THANH TOÁN ĐƠN THUỐC TRÊN ỨNG DỤNG',
        steps: [
          'Bước 1: Đăng nhập vào ứng dụng.',
          'Bước 2: Chọn "Thanh toán viện phí, đơn thuốc" => Chọn hồ sơ.',
          'Bước 3: Chọn thanh toán "Đơn thuốc" để xem danh sách và chọn đơn thuốc cần thanh toán.',
          'Bước 4: Chọn phương thức thanh toán và hoàn tất thanh toán.',
          'Bước 5: Quay lại ứng dụng để nhận phiếu bán thuốc Online.',
          'Bước 6: Nhận thông báo mời nhận thuốc trên ứng dụng và nhận thuốc tại Nhà thuốc A.',
          'Lưu ý để thanh toán đơn thuốc trên ứng dụng:',
          'Người bệnh không có Bảo hiểm Y tế',
          'Đơn thuốc phải được thanh toán trong ngày, thời gian thanh toán trong khung giờ 06h30 - 17h30 (thứ 2 - thứ 6) và 06h30 - 13h00 (thứ 7).',
        ],
      ),
    ],
  ),

];
