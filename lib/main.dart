import 'dart:math' show log;
import 'dart:io';

void arithmeticOperation(double a, double b, String op) {
  switch (op) {
    case '+':
      log('Result: ${a + b}' as num);
      break;
    case '-':
      log('Result: ${a - b}' as num);
      break;
    case '*':
      log('Result: ${a * b}' as num);
      break;
    case '/':
      if (b == 0) {
        log('Error: Division by zero' as num);
      } else {
        log('Result: ${a / b}' as num);
      }
      break;
    default:
      log('Invalid operator!' as num);
  }
}

void main() {
  log('Enter first number:' as num);
  //num is the parent superclass of both int and double
  double a = double.parse(stdin.readLineSync()!);
  //stdin.readLineSync() : waits for the user to type
  //double.parse() :  This takes the text string captured from the console and converts (parses) it into a numeric double value.

  log('Enter operator (+ - * /):' as num);
  String op = stdin.readLineSync()!;

  log('Enter second number:' as num);
  double b = double.parse(stdin.readLineSync()!);

  arithmeticOperation(a, b, op);
}
