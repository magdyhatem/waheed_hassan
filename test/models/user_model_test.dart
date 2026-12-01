import 'package:flutter_test/flutter_test.dart';
import 'package:waheed_hassan/models/user_model.dart';

void main() {
  group('UserModel Tests', () {
    test('fromJson and toJson are consistent', () {
      final json = {
        'id': 10,
        'name': 'محمود',
        'email': 'mahmoud@example.com',
        'phoneNumber': '01012345678',
        'countryCode': '+20',
        'token': 'secret_token_abc',
      };

      final user = UserModel.fromJson(json);
      expect(user.id, 10);
      expect(user.name, 'محمود');
      expect(user.email, 'mahmoud@example.com');
      expect(user.phoneNumber, '01012345678');
      expect(user.countryCode, '+20');
      expect(user.token, 'secret_token_abc');

      final serialized = user.toJson();
      expect(serialized, json);
    });

    test('copyWith updates fields properly', () {
      const user = UserModel(
        name: 'حسن',
        email: 'hassan@example.com',
      );

      final updated = user.copyWith(
        token: 'new_token',
        phoneNumber: '12345678',
      );

      expect(updated.name, 'حسن');
      expect(updated.email, 'hassan@example.com');
      expect(updated.token, 'new_token');
      expect(updated.phoneNumber, '12345678');
    });
  });
}
