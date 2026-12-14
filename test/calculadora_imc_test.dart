import 'package:calculadora_imc/utils/utils.dart';
import 'package:test/test.dart';

void main() {
  test('Calcular o IMC com peso e altura válidos', () {
    double peso = 70.0;
    double altura = 1.75;
    double imc = calcularIMC(peso, altura);
    expect(imc, closeTo(22.86, 0.01));
  });

  test('Calcular o IMC com peso inválido', () {
    double peso = -70.0;
    double altura = 1.75;
    double imc = calcularIMC(peso, altura);
    expect(imc, equals(0.0));
  });

  test('Calcular o IMC com altura inválida', () {
    double peso = 70.0;
    double altura = -1.75;
    double imc = calcularIMC(peso, altura);
    expect(imc, equals(0.0));
  });
}
