class AlturaInvalidaException implements Exception {
  final String message;
  String error() => "Altura inválida: $message";

  AlturaInvalidaException([this.message = 'Altura deve ser maior que zero.']);

  @override
  String toString() {
    return 'AlturaInvalidaException: ${error()}';
  }
}
