

DateTime? cambiarSemana(
  DateTime inicioSemana,
  int direccion,
) {
  return DateTime(inicioSemana.year, inicioSemana.month,
      inicioSemana.day + (direccion * 7));
}
