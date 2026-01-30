import 'dart:io';

void main() {
  int? n;
  while (true) {
    stdout.write("Nhập vào một số nguyên dương > 10: ");
    String? input = stdin.readLineSync();
    n = int.tryParse(input ?? '');

    if (n != null && n > 10) {
      break;
    }
    print('Giá trị không hợp lệ.');
  }
  int temp = n;
  int soChuSo = 0;
  int tongChuSo = 0;
  bool coSoLe = false;

  while (temp > 0) {
    int chuSo = temp % 10;
    soChuSo++;
    tongChuSo += chuSo;
    if (chuSo % 2 != 0) {
      coSoLe = true;
    }
    temp ~/= 10;
  }
  print('Số lượng chữ số: $soChuSo');
  print('Tổng các chữ số: $tongChuSo');
  print('${coSoLe ? "Có chứa chữ số lẻ" : "Không chứa chữ số lẻ"}');
}
