/// ================= FAQ MODEL =================
class SupportFaq {
  final String question;
  final String answer;

  const SupportFaq({
    required this.question,
    required this.answer,
  });
}

/// ================= FAQ DATA =================
const Map<String, List<SupportFaq>> supportFaqTabs = {
  'VẤN ĐỀ CHUNG': [
    SupportFaq(
      question:
      'Lợi ích khi sử dụng phần mềm đăng ký khám bệnh trực tuyến này là gì?',
      answer:
      'Phần mềm giúp người bệnh chủ động đặt lịch khám mọi lúc, mọi nơi; '
          'giảm thời gian chờ đợi tại bệnh viện; '
          'quản lý thông tin hồ sơ bệnh nhân dễ dàng và '
          'theo dõi lịch sử khám bệnh một cách thuận tiện.',
    ),
    SupportFaq(
      question:
      'Làm sao để sử dụng được phần mềm đăng ký khám bệnh trực tuyến?',
      answer:
      'Người dùng chỉ cần tải ứng dụng, đăng ký tài khoản, '
          'đăng nhập và thực hiện các bước chọn chuyên khoa, '
          'bác sĩ, thời gian khám theo hướng dẫn trên ứng dụng.',
    ),
    SupportFaq(
      question: 'Đăng ký khám bệnh online có mất phí không?',
      answer:
      'Việc đăng ký khám bệnh trực tuyến trên ứng dụng là hoàn toàn miễn phí. '
          'Người bệnh chỉ thanh toán chi phí khám chữa bệnh theo quy định của bệnh viện.',
    ),
    SupportFaq(
      question: 'Phần mềm có hỗ trợ đăng ký khám 24/7 không?',
      answer:
      'Có. Ứng dụng hỗ trợ đăng ký khám bệnh trực tuyến 24/7, '
          'giúp người bệnh chủ động sắp xếp thời gian khám phù hợp.',
    ),
    SupportFaq(
      question: 'Làm sao tôi biết được là đã thanh toán thành công?',
      answer:
      'Sau khi thanh toán thành công, hệ thống sẽ hiển thị thông báo xác nhận '
          'trên ứng dụng và gửi thông tin thanh toán trong lịch sử giao dịch.',
    ),
    SupportFaq(
      question: 'Tôi có thể đặt khám cho người nhà tôi được không?',
      answer:
      'Có. Một tài khoản có thể quản lý và đặt lịch khám cho nhiều hồ sơ '
          'người bệnh khác nhau, bao gồm người thân trong gia đình.',
    ),
    SupportFaq(
      question: 'Chức năng của tổng đài 1900 1607?',
      answer:
      'Tổng đài 1900 1607 hỗ trợ giải đáp thắc mắc, '
          'hướng dẫn sử dụng ứng dụng, '
          'hỗ trợ đặt lịch khám và xử lý các vấn đề phát sinh trong quá trình sử dụng.',
    ),
  ],



  'TÀI KHOẢN': [
    SupportFaq(
      question:
      '"Mã số người bệnh" là gì, làm sao tôi có thể biết được mã số người bệnh của mình?',
      answer:
      'Mã số người bệnh là mã định danh duy nhất do hệ thống bệnh viện cấp '
          'cho mỗi người bệnh nhằm quản lý thông tin và lịch sử khám chữa bệnh. '
          'Người bệnh có thể xem mã số này trong hồ sơ cá nhân trên ứng dụng '
          'hoặc hỏi trực tiếp tại quầy tiếp nhận của bệnh viện.',
    ),
    SupportFaq(
      question:
      'Tôi quên "Mã số người bệnh" của mình thì phải làm sao?',
      answer:
      'Trong trường hợp quên mã số người bệnh, bạn có thể '
          'liên hệ tổng đài 1900 1607 hoặc đến quầy tiếp nhận của bệnh viện '
          'để được hỗ trợ tra cứu lại thông tin.',
    ),
    SupportFaq(
      question:
      'Làm sao tôi biết bên mình đã có "Mã số người bệnh" chưa?',
      answer:
      'Nếu bạn đã từng khám bệnh hoặc đăng ký thông tin tại bệnh viện, '
          'rất có thể bạn đã được cấp mã số người bệnh. '
          'Bạn có thể kiểm tra trong mục hồ sơ cá nhân trên ứng dụng '
          'hoặc liên hệ tổng đài 1900 1607 để được xác nhận.',
    ),
    SupportFaq(
      question:
      'Tôi có thể tự cập nhật thông tin cá nhân của mình trên ứng dụng hay không?',
      answer:
      'Có. Người dùng có thể tự cập nhật một số thông tin cá nhân cơ bản '
          'trên ứng dụng. '
          'Đối với các thông tin quan trọng cần xác thực, '
          'vui lòng liên hệ bệnh viện hoặc tổng đài để được hỗ trợ.',
    ),
  ],



  'THANH TOÁN': [
    SupportFaq(
      question: 'Điều kiện để được hoàn tiền là gì?',
      answer:
      'Người bệnh sẽ được hoàn tiền trong trường hợp hủy phiếu khám '
          'theo đúng quy định của bệnh viện hoặc khi xảy ra lỗi phát sinh '
          'từ hệ thống trong quá trình thanh toán.',
    ),
    SupportFaq(
      question:
      'Hoàn tiền như thế nào? Bao lâu thì tôi nhận lại được tiền hoàn?',
      answer:
      'Sau khi yêu cầu hoàn tiền được xác nhận, hệ thống sẽ tiến hành '
          'hoàn tiền về phương thức thanh toán ban đầu. '
          'Thời gian hoàn tiền thường từ 3 đến 7 ngày làm việc '
          'tùy theo ngân hàng hoặc đơn vị trung gian thanh toán.',
    ),
    SupportFaq(
      question:
      'Tôi không có bất kỳ thẻ khám bệnh hoặc thẻ ngân hàng nào để thanh toán, vậy tôi phải làm sao?',
      answer:
      'Trong trường hợp không có thẻ ngân hàng hoặc thẻ khám bệnh, '
          'bạn có thể đăng ký khám trực tuyến và đến trực tiếp bệnh viện '
          'để thanh toán tại quầy theo hướng dẫn của nhân viên y tế.',
    ),
    SupportFaq(
      question:
      'Thông tin thanh toán của tôi có bị lộ khi tôi tiến hành thanh toán trên phần mềm không?',
      answer:
      'Ứng dụng sử dụng các tiêu chuẩn bảo mật cao để bảo vệ thông tin thanh toán. '
          'Mọi dữ liệu đều được mã hóa và không được lưu trữ trên hệ thống '
          'nhằm đảm bảo an toàn cho người dùng.',
    ),
    SupportFaq(
      question:
      'Tôi đăng nhập đúng tên tài khoản nhưng không thanh toán được?',
      answer:
      'Trường hợp này có thể do kết nối mạng không ổn định '
          'hoặc hệ thống đang được bảo trì. '
          'Bạn vui lòng kiểm tra lại kết nối internet hoặc thử lại sau. '
          'Nếu vẫn không thực hiện được, hãy liên hệ tổng đài 1900 1607 để được hỗ trợ.',
    ),
    SupportFaq(
      question:
      'Tôi muốn đăng ký khám online nhưng đến trực tiếp bệnh viện để thanh toán được không?',
      answer:
      'Có. Bạn có thể đăng ký khám trực tuyến trên ứng dụng '
          'và lựa chọn hình thức thanh toán trực tiếp tại bệnh viện khi đến khám.',
    ),
    SupportFaq(
      question:
      'Tôi nhập tài khoản thẻ nhưng bấm xác thực hoài không được?',
      answer:
      'Nguyên nhân có thể do thông tin thẻ chưa chính xác '
          'hoặc hệ thống xác thực của ngân hàng gặp sự cố. '
          'Bạn nên kiểm tra lại thông tin đã nhập hoặc liên hệ ngân hàng phát hành thẻ '
          'để được hỗ trợ.',
    ),
  ],

  'QUY ĐỊNH ĐẶT KHÁM': [
    SupportFaq(
      question:
      'Có thể đăng ký khám bệnh trong ngày bằng phần mềm không?',
      answer:
      'Phần mềm hỗ trợ đăng ký khám bệnh trước ngày khám. '
          'Việc đăng ký khám trong ngày sẽ phụ thuộc vào tình trạng tiếp nhận '
          'và quy định cụ thể của từng cơ sở y tế.',
    ),
    SupportFaq(
      question:
      'Có thể đăng ký khám bệnh trong khoảng thời gian nào?',
      answer:
      'Người bệnh có thể đăng ký khám bệnh trực tuyến 24/7 trên ứng dụng. '
          'Thời gian khám cụ thể sẽ được sắp xếp theo khung giờ làm việc '
          'và lịch tiếp nhận của bệnh viện.',
    ),
    SupportFaq(
      question:
      'Khi đi khám bệnh, tôi có cần chuẩn bị gì không?',
      answer:
      'Khi đi khám, người bệnh cần mang theo giấy tờ tùy thân, '
          'thẻ bảo hiểm y tế (nếu có) và các hồ sơ y tế liên quan '
          'để việc khám chữa bệnh được thuận lợi.',
    ),
    SupportFaq(
      question:
      'Tôi có việc đột xuất hoặc bận không đến khám được, tôi muốn huỷ phiếu khám có được không?',
      answer:
      'Người bệnh có thể huỷ phiếu khám đã đăng ký trên ứng dụng '
          'theo đúng thời gian và quy định huỷ khám của bệnh viện.',
    ),
    SupportFaq(
      question:
      'Tôi có thể thay đổi thông tin khám đã đặt qua phần mềm không?',
      answer:
      'Bạn có thể chỉnh sửa hoặc thay đổi một số thông tin khám '
          'trước thời gian khám theo quy định. '
          'Sau thời hạn cho phép, vui lòng liên hệ bệnh viện để được hỗ trợ.',
    ),
    SupportFaq(
      question:
      'Phần mềm có cho đăng ký khám bệnh với đối tượng Người bệnh sử dụng BHYT không?',
      answer:
      'Ứng dụng hỗ trợ đăng ký khám bệnh cho người bệnh có sử dụng BHYT. '
          'Khi đi khám, người bệnh cần mang theo thẻ BHYT và giấy tờ tùy thân '
          'để được hưởng quyền lợi theo quy định.',
    ),
    SupportFaq(
      question:
      'Làm sao có thể chọn đúng chuyên khoa để đăng ký khám qua phần mềm?',
      answer:
      'Ứng dụng cung cấp danh sách các chuyên khoa cùng mô tả chi tiết. '
          'Người bệnh có thể dựa vào triệu chứng hoặc nhu cầu khám '
          'để lựa chọn chuyên khoa phù hợp hoặc liên hệ tổng đài 1900 1607 '
          'để được tư vấn.',
    ),
  ],
};
