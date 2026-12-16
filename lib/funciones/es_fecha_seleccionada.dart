

bool? esFechaSeleccionada(
  DateTime fechaDia,
  DateTime fechaSeleccionada,
) {
  return fechaDia.year == fechaSeleccionada.year &&
      fechaDia.month == fechaSeleccionada.month &&
      fechaDia.day == fechaSeleccionada.day;
}
