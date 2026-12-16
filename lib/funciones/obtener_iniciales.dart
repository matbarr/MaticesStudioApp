

String obtenerIniciales(String nombreCompleto) {
  final palabras = nombreCompleto
      .trim()
      .split(RegExp(r'\s+'))
      .where((palabra) => palabra.isNotEmpty)
      .toList();

  if (palabras.isEmpty) {
    return '?';
  }

  return palabras.take(2).map((palabra) => palabra[0].toUpperCase()).join();
}
