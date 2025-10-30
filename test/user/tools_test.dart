import 'package:flutter_test/flutter_test.dart';
import 'package:register_user/user/tools.dart';

void main() {
  group('Tools Functions', () {
    group('dateToString', () {
      test('should format date correctly', () {
        final date = DateTime(2023, 10, 15);
        final result = dateToSting(date);
        expect(result, '15/10/2023');
      });

      test('should handle single digit day and month', () {
        final date = DateTime(2023, 1, 5);
        final result = dateToSting(date);
        expect(result, '5/1/2023');
      });

      test('should handle leap year date', () {
        final date = DateTime(2024, 2, 29);
        final result = dateToSting(date);
        expect(result, '29/2/2024');
      });
    });

    group('getImages', () {
      test('should return correct image URL for January', () {
        final result = getImages(1);
        expect(result, 'https://picsum.photos/seed/January/600?blur=3');
      });

      test('should return correct image URL for December', () {
        final result = getImages(12);
        expect(result, 'https://picsum.photos/seed/December/600?blur=3');
      });

      test('should return correct image URL for June', () {
        final result = getImages(6);
        expect(result, 'https://picsum.photos/seed/June/600?blur=3');
      });

      test('should handle all months correctly', () {
        final months = [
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
        ];

        for (int i = 1; i <= 12; i++) {
          final result = getImages(i);
          expect(
            result,
            'https://picsum.photos/seed/${months[i - 1]}/600?blur=3',
          );
        }
      });

      test('should throw RangeError for invalid month', () {
        expect(() => getImages(0), throwsRangeError);
        expect(() => getImages(13), throwsRangeError);
      });
    });
  });
}
