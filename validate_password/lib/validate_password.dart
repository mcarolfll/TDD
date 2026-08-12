// PS C:\Users\Aluno\validate_password> dart test           
// 00:00 +0 -1: loading test\validate_password_test.dart [E]          
//   Failed to load "test\validate_password_test.dart":
//   test/validate_password_test.dart:6:12: Error: Method not found: 'validarsenha'.
//       expect(validarsenha('12345678'), isTrue);
//              ^^^^^^^^^^^^

//foi dado esse erro, com isso foi feito  o validate_password.dart

bool validarsenha(String senha) {
  if (senha.length < 8) {
    return false;
  }

  if (!senha.contains(RegExp(r'[A-Z]'))) {
    return false;
  }

  return true;
}