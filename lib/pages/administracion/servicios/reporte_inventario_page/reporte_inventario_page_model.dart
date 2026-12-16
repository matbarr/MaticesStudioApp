import '/componentes/menu/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'reporte_inventario_page_widget.dart' show ReporteInventarioPageWidget;
import 'package:flutter/material.dart';

class ReporteInventarioPageModel
    extends FlutterFlowModel<ReporteInventarioPageWidget> {
  ///  Local state fields for this page.

  DateTime? fechaInicio;

  DateTime? fechaFin;

  ///  State fields for stateful widgets in this page.

  // State field(s) for filtroTipoDropdown widget.
  String? filtroTipoDropdownValue;
  FormFieldController<String>? filtroTipoDropdownValueController;
  // State field(s) for filtroProductoField widget.
  FocusNode? filtroProductoFieldFocusNode;
  TextEditingController? filtroProductoFieldTextController;
  String? Function(BuildContext, String?)?
      filtroProductoFieldTextControllerValidator;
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
    filtroProductoFieldFocusNode?.dispose();
    filtroProductoFieldTextController?.dispose();

    menuModel.dispose();
  }
}
