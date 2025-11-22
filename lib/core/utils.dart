import 'dart:math';

extension StringExtension on String {
  String capitalize() {
    return split(
      ' ',
    ).map((e) => e.substring(0, 1).toUpperCase() + e.substring(1)).join(' ');
  }
}

extension DateTimeExtension on DateTime {
  String formatDate() {
    final monthNames = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${day.toString().padLeft(2, '0')} ${monthNames[month - 1]}, $year';
  }
}



String randomId() {
  List<String> characters = 'abcdefghijklmnopqrstuvwxyz0123456789'.split('');
  String id = '';
  for (int i = 0; i < 10; i++) {
    id += characters[Random().nextInt(characters.length)];
  }
  return id;
}