import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'registrar_movimiento_sheet_widget.dart'
    show RegistrarMovimientoSheetWidget;
import 'package:flutter/material.dart';

class RegistrarMovimientoSheetModel
    extends FlutterFlowModel<RegistrarMovimientoSheetWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for tipoMovimientoDropdown widget.
  String? tipoMovimientoDropdownValue;
  FormFieldController<String>? tipoMovimientoDropdownValueController;
  // State field(s) for cantidadMovimientoField widget.
  FocusNode? cantidadMovimientoFieldFocusNode;
  TextEditingController? cantidadMovimientoFieldTextController;
  String? Function(BuildContext, String?)?
      cantidadMovimientoFieldTextControllerValidator;
  String? _cantidadMovimientoFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Duracion is required';
    }

    return null;
  }

  // State field(s) for motivoMovimientoField widget.
  FocusNode? motivoMovimientoFieldFocusNode;
  TextEditingController? motivoMovimientoFieldTextController;
  String? Function(BuildContext, String?)?
      motivoMovimientoFieldTextControllerValidator;
  String? _motivoMovimientoFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Precio is required';
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    cantidadMovimientoFieldTextControllerValidator =
        _cantidadMovimientoFieldTextControllerValidator;
    motivoMovimientoFieldTextControllerValidator =
        _motivoMovimientoFieldTextControllerValidator;
  }

  @override
  void dispose() {
    cantidadMovimientoFieldFocusNode?.dispose();
    cantidadMovimientoFieldTextController?.dispose();

    motivoMovimientoFieldFocusNode?.dispose();
    motivoMovimientoFieldTextController?.dispose();
  }
}
