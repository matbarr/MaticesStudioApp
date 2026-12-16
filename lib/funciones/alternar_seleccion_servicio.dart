
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';

List<ServicioSeleccionStruct> alternarSeleccionServicio(
  List<ServicioSeleccionStruct> seleccionados,
  ServicioSeleccionStruct servicio,
) {
  final nuevaSeleccion = List<ServicioSeleccionStruct>.from(seleccionados);

  final existe = nuevaSeleccion.any(
    (item) => item.idServicio == servicio.idServicio,
  );

  if (existe) {
    nuevaSeleccion.removeWhere(
      (item) => item.idServicio == servicio.idServicio,
    );
  } else {
    nuevaSeleccion.add(servicio);
  }

  return nuevaSeleccion;
}
