// PS C:\Users\Aluno\validate_password> dart test
// 00:00 +0 -1: test\validate_password_test.dart: Deve exigir pelo menos uma letra maiúscula [E]
//   Expected: false
//     Actual: <true>
  
//   package:matcher                       expect
//   test\validate_password_test.dart 6:3  main.<fn>


import 'package:test/test.dart';
import '../lib/validate_password.dart';

void main() {
  test('Deve exigir pelo menos uma letra maiúscula', () {
  expect(validarsenha('abcdefgh'), isFalse);
});
}