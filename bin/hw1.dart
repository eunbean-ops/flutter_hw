import 'dart:io';

void main() {
  // 사용자 입력 받기
  stdout.write("정수를 입력하세요: ");
  String? input = stdin.readLineSync();

  if (input == null) {
    print("입력이 없습니다.");
    return;
  }

  // 입력값을 정수로 변환
  int number = int.parse(input);

  // 음수일 경우 양수로 변환 (부호는 따로 유지 가능)
  int temp = number.abs();
  int sum = 0;

  // 각 자리수 합 계산
  while (temp > 0) {
    sum += temp % 10;  // 나머지 = 마지막 자리
    temp ~/= 10;       // 정수 나눗셈 (자리 이동)
  }

  // 출력
  print("자리수 합: ${number < 0 ? '-' : ''}$sum");
}
