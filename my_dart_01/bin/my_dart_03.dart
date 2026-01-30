import 'dart:io';
import 'dart:math';

bool laSNT(int n) {
  if (n < 2) return false;
  for (int i = 2; i <= sqrt(n); i++) {
    if (n % i == 0) return false;
  }
  return true;
}

void main() {
  List<int> ds = [];
  stdout.write("Nhập số lượng phần tử: ");
  int n = int.parse(stdin.readLineSync()!);

  for (int i = 0; i < n; i++) {
    stdout.write("Nhập phần tử thứ ${i + 1}: ");
    int value = int.parse(stdin.readLineSync()!);
    ds.add(value);
  }

  print("\nDanh sách vừa nhập: $ds");

  int tong = ds.fold(0, (previousValue, element) => previousValue + element);
  print("\nTổng các phần tử: $tong");

  List<int> soNguyenTo = ds.where((num) => laSNT(num)).toList();
  print(
    "\nCác số nguyên tố trong danh sách: ${soNguyenTo.isEmpty ? "Không có" : soNguyenTo}",
  );

  stdout.write("\nNhập một giá trị bất kỳ để kiểm tra: ");
  int x = int.parse(stdin.readLineSync()!);
  int viTri = ds.indexOf(x);
  if (viTri != -1) {
    print("Giá trị $x được tìm thấy tại vị trí: $viTri");
  } else {
    ds.insert(0, x);
    print("Giá trị $x không có trong danh sách. Đã thêm vào đầu.");
    print("Danh sách mới: $ds");
  }
}
