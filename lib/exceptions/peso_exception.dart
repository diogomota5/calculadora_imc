class PesoInvalidoException implements Exception {
  final String message;
  String error() => "Peso inválido: $message";

  PesoInvalidoException([this.message = 'Peso deve ser maior que zero.']);

  @override
  String toString() {
    return 'PesoInvalidoException: ${error()}';
  }
}
