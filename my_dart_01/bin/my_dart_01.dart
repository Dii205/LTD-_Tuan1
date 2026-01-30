import 'dart:io';

void main(List<String> arguments) {
  stdout.write('Nhập số lượng que kem: ');
  int? soLuong = int.tryParse(stdin.readLineSync()!);

  stdout.write('Nhập giá tiền que kem: ');
  double? giaTien = double.tryParse(stdin.readLineSync()!);

  if (soLuong == null || giaTien == null || soLuong <=0 || giaTien <= 0){
    print('Vui lòng nhập giá trị hợp lệ.');
    return;
  }

  double tongTien = soLuong * giaTien;
  double giamGia = 0;

  if (soLuong > 10){
    giamGia = 0.1;
  }
  else if (soLuong >= 5 && soLuong <= 10){
    giamGia = 0.05;
  }
  else{
    giamGia = 0;
  }

  double thanhTien = tongTien * (1 - giamGia);

  print('Tổng tiền: ${thanhTien.toStringAsFixed(0)} VNĐ.');
}
