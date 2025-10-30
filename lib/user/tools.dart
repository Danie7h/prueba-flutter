String dateToSting(DateTime date) => '${date.day}/${date.month}/${date.year}';

String getImages(int month) {
  String images = <String>[
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ][month - 1];
  return 'https://picsum.photos/seed/$images/600?blur=3';
}
