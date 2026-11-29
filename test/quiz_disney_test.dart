import 'package:quiz_disney/quiz_disney.dart';
import 'package:test/test.dart';

void main() {
  test('aceita letra minúscula', () {
    expect(validarResposta('a'), 'A');
  });

  test('rejeita resposta inválida ou vazia', () {
    expect(validarResposta('E'), isNull);
    expect(validarResposta(''), isNull);
  });
}