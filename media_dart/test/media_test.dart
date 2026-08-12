// PS C:\Users\Aluno\tdd_dart> dart test
// 00:00 +0 -1: test\media_test.dart: Deve lançar erro para nota inválida [E]        
//   Expected: throws <Instance of 'ArgumentError'>
//     Actual: <Closure: () => double>
//      Which: returned <9.0>
  
//   package:matcher           expect
//   test\media_test.dart 6:3  main.<fn>


//o numero 12 ele ainda esta aceitando


import 'package:test/test.dart';
import '../lib/media.dart';

void main() {
test('Deve lançar erro para nota inválida', () {
  expect(
    () => calcularMedia([8, 12, 7]),
    throwsArgumentError,
  );
});
}