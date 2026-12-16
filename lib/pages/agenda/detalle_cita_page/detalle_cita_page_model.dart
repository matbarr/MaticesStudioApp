import '/backend/backend.dart';
import '/componentes/menu/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'detalle_cita_page_widget.dart' show DetalleCitaPageWidget;
import 'package:flutter/material.dart';

class DetalleCitaPageModel extends FlutterFlowModel<DetalleCitaPageWidget> {
  ///  Local state fields for this page.

  int? ivaCuenta = 0;

  int? subtotalCuenta = 0;

  int? totalCuenta;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in Container widget.
  ClientasRecord? clientaWhats;
  // Stores action output result for [Firestore Query - Query a collection] action in Container widget.
  ServiciosCitaRecord? servicioWhats;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  CuentasRecord? cuentaExistente;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  CuentasRecord? nuevaCuenta;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<ServiciosCitaRecord>? serviciosDeCita;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  ConfiguracionRecord? config;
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
