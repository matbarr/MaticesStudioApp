import '/componentes/encabezados/encabezado_seccion/encabezado_seccion_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cliente_seleccionado_card_widget.dart'
    show ClienteSeleccionadoCardWidget;
import 'package:flutter/material.dart';

class ClienteSeleccionadoCardModel
    extends FlutterFlowModel<ClienteSeleccionadoCardWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for EncabezadoSeccion component.
  late EncabezadoSeccionModel encabezadoSeccionModel;

  @override
  void initState(BuildContext context) {
    encabezadoSeccionModel =
        createModel(context, () => EncabezadoSeccionModel());
  }

  @override
  void dispose() {
    encabezadoSeccionModel.dispose();
  }
}
