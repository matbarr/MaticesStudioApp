

DateTime? obtenerInicioSemana(DateTime fecha) {
  final dia = DateTime(fecha.year, fecha.month, fecha.day);

  return DateTime(dia.year, dia.month, dia.day - (dia.weekday - 1));
}
