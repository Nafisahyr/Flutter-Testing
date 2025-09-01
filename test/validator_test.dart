import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_testing/utils/validator.dart';

void main() {
  group('Email Validator', () {
    test('mengembalikan true untuk email valid', () {
      expect(Validator.isValidEmail('user@gmail.com'), true);
    });

    test('mengembalikan false untuk email tidak valid', () {
      expect(Validator.isValidEmail(''), false); 
      expect(Validator.isValidEmail('invalid-email'), false); 
      expect(Validator.isValidEmail('user@gmail'), false); 
      expect(Validator.isValidEmail('user@gmail.'), false);
    });
  });
}
