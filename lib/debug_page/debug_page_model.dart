import '/componentes/encabezados/encabezado_pagina/encabezado_pagina_widget.dart';
import '/componentes/encabezados/encabezado_seccion/encabezado_seccion_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'debug_page_widget.dart' show DebugPageWidget;
import 'package:flutter/material.dart';

class DebugPageModel extends FlutterFlowModel<DebugPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for EncabezadoPagina component.
  late EncabezadoPaginaModel encabezadoPaginaModel;
  // Model for EncabezadoSeccion component.
  late EncabezadoSeccionModel encabezadoSeccionModel1;
  // State field(s) for buscadorClienta widget.
  FocusNode? buscadorClientaFocusNode;
  TextEditingController? buscadorClientaTextController;
  String? Function(BuildContext, String?)?
      buscadorClientaTextControllerValidator;
  // Model for EncabezadoSeccion component.
  late EncabezadoSeccionModel encabezadoSeccionModel2;
  // Model for EncabezadoSeccion component.
  late EncabezadoSeccionModel encabezadoSeccionModel3;
  // Model for EncabezadoSeccion component.
  late EncabezadoSeccionModel encabezadoSeccionModel4;
  // Model for EncabezadoSeccion component.
  late EncabezadoSeccionModel encabezadoSeccionModel5;

  @override
  void initState(BuildContext context) {
    encabezadoPaginaModel = createModel(context, () => EncabezadoPaginaModel());
    encabezadoSeccionModel1 =
        createModel(context, () => EncabezadoSeccionModel());
    encabezadoSeccionModel2 =
        createModel(context, () => EncabezadoSeccionModel());
    encabezadoSeccionModel3 =
        createModel(context, () => EncabezadoSeccionModel());
    encabezadoSeccionModel4 =
        createModel(context, () => EncabezadoSeccionModel());
    encabezadoSeccionModel5 =
        createModel(context, () => EncabezadoSeccionModel());
  }

  @override
  void dispose() {
    encabezadoPaginaModel.dispose();
    encabezadoSeccionModel1.dispose();
    buscadorClientaFocusNode?.dispose();
    buscadorClientaTextController?.dispose();

    encabezadoSeccionModel2.dispose();
    encabezadoSeccionModel3.dispose();
    encabezadoSeccionModel4.dispose();
    encabezadoSeccionModel5.dispose();
  }
}
