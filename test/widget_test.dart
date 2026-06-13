import 'package:flutter_test/flutter_test.dart';
import 'package:veracity_app/models/claim_result.dart';

void main() {
  group('ClaimResult JSON Parsing Unit Tests', () {
    test('Should parse valid JSON response correctly', () {
      final json = {
        'score': 85,
        'status': 'True',
        'explanation': 'Statement is correct according to trusted news.',
        'sources': [
          {'title': 'Gazeta article', 'url': 'https://gazeta.uz/some-article'},
        ],
      };

      final result = ClaimResult.fromJson(json);

      expect(result.score, 85);
      expect(result.status, 'True');
      expect(
        result.explanation,
        'Statement is correct according to trusted news.',
      );
      expect(result.sources.length, 1);
      expect(result.sources.first.title, 'Gazeta article');
      expect(result.sources.first.url, 'https://gazeta.uz/some-article');
    });

    test('Should fallback to defaults when JSON values are null', () {
      final json = <String, dynamic>{
        'score': null,
        'status': null,
        'explanation': null,
        'sources': null,
      };

      final result = ClaimResult.fromJson(json);

      expect(result.score, 0);
      expect(result.status, 'Unverified');
      expect(result.explanation, '');
      expect(result.sources, isEmpty);
    });
  });
}
