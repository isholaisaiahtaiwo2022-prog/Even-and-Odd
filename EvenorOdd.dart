import 'dart:io';

void main() {
  print('Enter multiple integers separated by spaces, then press Enter:');
  final line = stdin.readLineSync();

  if (line == null || line.trim().isEmpty) {
    print('No input provided. Please run the program again and enter numbers.');
    return;
  }

  final numbers = <int>[];
  for (final token in line.trim().split(RegExp(r'\s+'))) {
    final value = int.tryParse(token);
    if (value == null) {
      print('Invalid number skipped: "$token"');
      continue;
    }
    numbers.add(value);
  }

  if (numbers.isEmpty) {
    print('No valid integers were entered.');
    return;
  }

  final evens = numbers.where((n) => n % 2 == 0).toList();
  final odds = numbers.where((n) => n % 2 != 0).toList();

  print('Even numbers: ${evens.isEmpty ? 'None' : evens.join(', ')}');
  print('Odd numbers: ${odds.isEmpty ? 'None' : odds.join(', ')}');
}
