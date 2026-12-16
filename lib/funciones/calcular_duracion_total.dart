

int? calcularDuracionTotal(List<int>? duraciones) {
  int calcularDuracionTotal(List<int>? duraciones) {
    return duraciones?.fold<int>(
          0,
          (total, duracion) => total + duracion,
        ) ??
        0;
  }
  return null;
}
