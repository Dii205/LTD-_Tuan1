import 'dart:io';
import 'dart:convert';

void main() {
  stdout.encoding = utf8;
  stdout.write("Nhập vào một chuỗi: ");
  // sử dụng ?? "" để tránh giá trị null
  String input = stdin.readLineSync(encoding: utf8) ?? "";
  print("Chuỗi vừa nhập: $input");

  print("Chuỗi có ${demNguyenAm(input)} ký tự là nguyên âm.");

  print("Chuỗi có ${demTu(input)} từ.");

  laDoiXung(input);

  print("Đảo ngược từ: ${daoNguoc(input)}");
}

int demNguyenAm(String s) {
  int dem = 0;
  String chuThuong = s.toLowerCase();
  String nguyenAm =
      "aeiouyáàảãạăắằẳẵặâấầẩẫậéèẻẽẹêếềểễệíìỉĩịóòỏõọôốồổỗộơớờởỡợúùủũụưứừửữự";
  for (int i = 0; i < chuThuong.length; i++) {
    if (nguyenAm.contains(chuThuong[i])) dem++;
  }
  return dem;
}

int demTu(String s) {
  // trim() để bỏ khoảng trắng thừa ở 2 đầu
  String chuoi = s.trim();
  if (chuoi.isEmpty) return 0;
  // split(RegExp(r'\s+')) để tách chuỗi khoảng trắng
  List<String> dsTu = chuoi.split(RegExp(r'\s+'));
  return dsTu.length;
}

void laDoiXung(String s) {
  String chuoi = s.replaceAll(' ', '').toLowerCase();
  for (int i = 0; i < chuoi.length / 2; i++) {
    if (chuoi[i] != chuoi[chuoi.length - 1 - i]) {
      print("Chuỗi không đối xứng.");
      return;
    }
  }
  print("Chuỗi đối xứng.");
}

String daoNguoc(String s) {
  List<String> tu = s.trim().split(RegExp(r'\s+'));
  List<String> tuDao = tu.reversed.toList();
  return tuDao.join(' ');
}
