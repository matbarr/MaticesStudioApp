import '/componentes/menu/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'saldos_pendientes_widget.dart' show SaldosPendientesWidget;
import 'package:flutter/material.dart';

class SaldosPendientesModel extends FlutterFlowModel<SaldosPendientesWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for filtroEstado widget.
  String? filtroEstadoValue;
  FormFieldController<String>? filtroEstadoValueController;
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
