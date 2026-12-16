
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';

List<ServicioSeleccionStruct>? filtrarServicios(
  List<ServicioSeleccionStruct> catalogo,
  String busqueda,
  String categoria,
) {
  String normalizar(String texto) {
    String resultado = texto.trim().toLowerCase();

    const equivalencias = {
      'á': 'a',
      'é': 'e',
      'í': 'i',
      'ó': 'o',
      'ú': 'u',
      'ü': 'u',
    };

    equivalencias.forEach((original, reemplazo) {
      resultado = resultado.replaceAll(original, reemplazo);
    });

    return resultado;
  }

  final textoNormalizado = normalizar(busqueda);
  final categoriaNormalizada = normalizar(categoria);

  return catalogo.where((servicio) {
    final nombreServicio = normalizar(servicio.nombreServicio);
    final categoriaServicio = normalizar(servicio.categoriaServicio);

    final coincideBusqueda = nombreServicio.contains(textoNormalizado);

    final coincideCategoria = categoriaNormalizada.isEmpty ||
        categoriaNormalizada == 'todos' ||
        categoriaServicio == categoriaNormalizada;

    return coincideBusqueda && coincideCategoria;
  }).toList();
}
