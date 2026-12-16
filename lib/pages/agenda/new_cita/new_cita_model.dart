import '/componentes/encabezados/encabezado_pagina/encabezado_pagina_widget.dart';
import '/componentes/encabezados/encabezado_seccion/encabezado_seccion_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'new_cita_widget.dart' show NewCitaWidget;
import 'package:flutter/material.dart';

class NewCitaModel extends FlutterFlowModel<NewCitaWidget> {
  ///  Local state fields for this page.

  bool clientaSeleccionada = false;

  ///  State fields for stateful widgets in this page.

  // Model for EncabezadoPagina component.
  late EncabezadoPaginaModel encabezadoPaginaModel;
  // Model for EncabezadoSeccion component.
  late EncabezadoSeccionModel encabezadoSeccionModel;
  // State field(s) for buscadorClienta widget.
  FocusNode? buscadorClientaFocusNode;
  TextEditingController? buscadorClientaTextController;
  String? Function(BuildContext, String?)?
      buscadorClientaTextControllerValidator;

  @override
  void initState(BuildContext context) {
    encabezadoPaginaModel = createModel(context, () => EncabezadoPaginaModel());
    encabezadoSeccionModel =
        createModel(context, () => EncabezadoSeccionModel());
  }

  @override
  void dispose() {
    encabezadoPaginaModel.dispose();
    encabezadoSeccionModel.dispose();
    buscadorClientaFocusNode?.dispose();
    buscadorClientaTextController?.dispose();
  }
}
