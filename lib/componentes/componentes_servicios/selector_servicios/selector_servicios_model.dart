import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'selector_servicios_widget.dart' show SelectorServiciosWidget;
import 'package:flutter/material.dart';

class SelectorServiciosModel extends FlutterFlowModel<SelectorServiciosWidget> {
  ///  Local state fields for this component.

  List<ServicioSeleccionStruct> serviciosTemporales = [];
  void addToServiciosTemporales(ServicioSeleccionStruct item) =>
      serviciosTemporales.add(item);
  void removeFromServiciosTemporales(ServicioSeleccionStruct item) =>
      serviciosTemporales.remove(item);
  void removeAtIndexFromServiciosTemporales(int index) =>
      serviciosTemporales.removeAt(index);
  void insertAtIndexInServiciosTemporales(
          int index, ServicioSeleccionStruct item) =>
      serviciosTemporales.insert(index, item);
  void updateServiciosTemporalesAtIndex(
          int index, Function(ServicioSeleccionStruct) updateFn) =>
      serviciosTemporales[index] = updateFn(serviciosTemporales[index]);

  String categoriaSeleccionada = 'Todos';

  String? textoBusqueda = '\"\"';

  ///  State fields for stateful widgets in this component.

  // State field(s) for TextFieldBuscarServicios widget.
  FocusNode? textFieldBuscarServiciosFocusNode;
  TextEditingController? textFieldBuscarServiciosTextController;
  String? Function(BuildContext, String?)?
      textFieldBuscarServiciosTextControllerValidator;
  // State field(s) for ChoiceChipsCategorias widget.
  FormFieldController<List<String>>? choiceChipsCategoriasValueController;
  String? get choiceChipsCategoriasValue =>
      choiceChipsCategoriasValueController?.value?.firstOrNull;
  set choiceChipsCategoriasValue(String? val) =>
      choiceChipsCategoriasValueController?.value = val != null ? [val] : [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldBuscarServiciosFocusNode?.dispose();
    textFieldBuscarServiciosTextController?.dispose();
  }
}
