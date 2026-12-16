

List<DateTime>? generarFechasSemana(DateTime inicioSemana) {
  return List.generate(6, (index) {
    return DateTime(
        inicioSemana.year, inicioSemana.month, inicioSemana.day + index);
  });
}
