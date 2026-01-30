import 'dart:io';
import 'dart:math';

void TBCSoLe(List<int> l) {
  List<int> soLe = l.where((n) => n % 2 != 0).toList();
  if (soLe.isEmpty) {
    print("Danh sách không có số lẻ.");
  } else {
    int tong = 0;
    for (int n in soLe) {
      tong += n;
    }
    double tbc = tong / soLe.length;
    print("Trung bình cộng các số lẻ: ${tbc.toStringAsFixed(2)}");
  }
}

bool laDoiXung(List<int> l) {
  for (int i = 0; i < l.length / 2; i++) {
    if (l[i] != l[l.length - 1 - i]) return false;
  }
  return true;
}

bool laTangDan(List<int> l) {
  for (int i = 0; i < l.length - 1; i++) {
    if (l[i] > l[i + 1]) return false;
  }
  return true;
}

int timMax(List<int> l) {
  int max = l[0];
  for (int i = 1; i < l.length; i++) {
    if (l[i] > max) max = l[i];
  }
  return max;
}

void timSoChanLonNhat(List<int> l) {
  List<int> soChan = l.where((n) => n % 2 == 0).toList();
  if (soChan.isEmpty) {
    print("Danh sách không có số chẵn.");
  } else {
    int max = timMax(soChan);
    print("Số chẵn lớn nhất: $max");
  }
}

void xoaPhanTu(List<int> l) {
  stdout.write("Nhập giá trị cần xóa: ");
  int n = int.parse(stdin.readLineSync()!);
  if (!l.contains(n)) {
    print("Không tìm thấy $n");
  } else {
    l.removeWhere((i) => i == n);
    print("Đã xóa thành công. Danh sách còn lại: $l");
  }
}

void main() {
  stdout.write("Nhập kích thước mảng: ");
  int n = int.parse(stdin.readLineSync()!);

  Random r = Random();
  List<int> soNguyen = List.generate(n, (_) => r.nextInt(96) + 5);
  print("Danh sách các phần tử: $soNguyen");

  TBCSoLe(soNguyen);

  print(
    "${laDoiXung(soNguyen) ? "Là danh sách đối xứng." : "Không phải là danh sách đối xứng."}",
  );

  print(
    "${laTangDan(soNguyen) ? "Là danh sách tăng dần." : "Không phải là danh sách tăng dần."}",
  );

  print("Phần tử lớn nhất: ${timMax(soNguyen)}");

  timSoChanLonNhat(soNguyen);

  xoaPhanTu(soNguyen);
}
