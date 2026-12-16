import '/componentes/menu/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'historial_financiero_widget.dart' show HistorialFinancieroWidget;
import 'package:flutter/material.dart';

class HistorialFinancieroModel
    extends FlutterFlowModel<HistorialFinancieroWidget> {
  ///  Local state fields for this page.

  DateTime? fechaDesde;

  DateTime? fechaHasta;

  ///  State fields for stateful widgets in this page.

  // State field(s) for filtroEstado widget.
  String? filtroEstadoValue;
  FormFieldController<String>? filtroEstadoValueController;
  DateTime? datePicked1;
  DateTime? datePicked2;
  // Model for menu component.
  late MenuModel menuModel;

  @override
  void initState(BuildContext context) {
    menuModel = createModel(context, () => MenuModel());
  }

  @override
  void dispose() {
    menuModel.dispose();
  }
}
