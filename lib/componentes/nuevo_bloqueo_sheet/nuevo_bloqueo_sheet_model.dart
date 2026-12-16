import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'nuevo_bloqueo_sheet_widget.dart' show NuevoBloqueoSheetWidget;
import 'package:flutter/material.dart';

class NuevoBloqueoSheetModel extends FlutterFlowModel<NuevoBloqueoSheetWidget> {
  ///  Local state fields for this component.

  DateTime? inicio;

  DateTime? fin;

  DocumentReference? empleadoSelRef;

  ///  State fields for stateful widgets in this component.

  // State field(s) for tipoDropDown widget.
  String? tipoDropDownValue;
  FormFieldController<String>? tipoDropDownValueController;
  // State field(s) for motivoField widget.
  FocusNode? motivoFieldFocusNode;
  TextEditingController? motivoFieldTextController;
  String? Function(BuildContext, String?)? motivoFieldTextControllerValidator;
  // State field(s) for tituloField widget.
  FocusNode? tituloFieldFocusNode;
  TextEditingController? tituloFieldTextController;
  String? Function(BuildContext, String?)? tituloFieldTextControllerValidator;
  DateTime? datePicked1;
  // State field(s) for diaCompletoSwitch widget.
  bool? diaCompletoSwitchValue;
  DateTime? datePicked2;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<CitasRecord>? citasEnConflicto;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    motivoFieldFocusNode?.dispose();
    motivoFieldTextController?.dispose();

    tituloFieldFocusNode?.dispose();
    tituloFieldTextController?.dispose();
  }
}
