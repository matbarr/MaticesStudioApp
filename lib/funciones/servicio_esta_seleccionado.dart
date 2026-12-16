
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';

bool? servicioEstaSeleccionado(
  List<ServicioSeleccionStruct> seleccionados,
  String idServicio,
) {
  return seleccionados.any(
    (servicio) => servicio.idServicio == idServicio,
  );
}
