import 'dart:io';

import 'package:calculadora_imc/exceptions/altura_exception.dart';
import 'package:calculadora_imc/exceptions/peso_exception.dart';

String lerConsole(String texto) {
  print(texto);
  var line = stdin.readLineSync();
  return line ?? '';
}

double lerConsoleDouble(String texto) {
  do {
    var numero = double.tryParse(lerConsole(texto));
    if (numero == null) {
      print('Número informado incorreto, por favor digite um número válido.');
    } else {
      return numero;
    }
  } while (true);
}

double calcularIMC(double peso, double altura) {
  try {
    double imc = 0.0;
    if (peso <= 0) {
      throw PesoInvalidoException();
    } else if (altura <= 0) {
      throw AlturaInvalidaException();
    }
    imc = peso / (altura * altura);
    return imc;
  } catch (e) {
    print('Erro ao calcular IMC: ${e.toString()}');
    return 0.0;
  }
}

String classificarIMC(double imc) {
  if (imc < 16) {
    return 'Seu IMC indica Magreza grave';
  } else if (imc >= 16 && imc < 17) {
    return 'Seu IMC indica Magreza moderada';
  } else if (imc >= 17 && imc < 18.5) {
    return 'Seu IMC indica Magreza leve';
  } else if (imc >= 18.5 && imc < 24.9) {
    return 'Seu IMC indica Saudável';
  } else if (imc >= 25 && imc < 30) {
    return 'Seu IMC indica Sobrepeso';
  } else if (imc >= 30 && imc < 35) {
    return 'Seu IMC indica Obesidade grau I';
  } else if (imc >= 35 && imc < 40) {
    return 'Seu IMC indica Obesidade grau II - Severa';
  } else {
    return 'Seu IMC indica Obesidade grau III - Mórbida';
  }
}

void execute() {
  print('Bem-vindo ao sistema de cálculo de IMC!');
  String nome = lerConsole('Digite o nome do usuário: ');
  double peso = lerConsoleDouble('Digite o peso do usuário (kg): ');
  double altura = lerConsoleDouble('Digite a altura do usuário (m): ');

  double imc = calcularIMC(peso, altura);
  String classificacao = classificarIMC(imc);

  print('Usuário: $nome');
  print('Peso: $peso kg');
  print('Altura: $altura m');
  print('IMC: $imc');
  print(classificacao);
}
