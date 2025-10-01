import 'dart:io';
import 'package:dart1/dart1.dart' as dart1;

void main(List<String> arguments) {
  print('Hello world: ${dart1.calculate()}!');
  print(arguments);

  stdout.write("Press ant key");
  stdin.readLineSync;
}
