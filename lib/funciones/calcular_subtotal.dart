

int? calcularSubtotal(List<int>? precios) {
  int calcularSubtotal(List<int>? precios) {
    return precios?.fold<int>(
          0,
          (total, precio) => total + precio,
        ) ??
        0;
  }
  return null;
}
