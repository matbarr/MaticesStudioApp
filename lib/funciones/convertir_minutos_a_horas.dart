

String convertirMinutosAHoras(int duracionMinutos) {
  if (duracionMinutos <= 0) {
    return '0 min';
  }

  int horas = duracionMinutos ~/ 60;
  int minutos = duracionMinutos % 60;

  if (horas == 0) {
    return '$minutos min';
  }

  if (minutos == 0) {
    return '$horas h';
  }

  return '$horas h $minutos min';
}
