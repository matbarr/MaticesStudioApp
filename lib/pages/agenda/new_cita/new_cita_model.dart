import '/backend/backend.dart';
import '/componentes/encabezados/encabezado_pagina/encabezado_pagina_widget.dart';
import '/componentes/encabezados/encabezado_seccion/encabezado_seccion_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'new_cita_widget.dart' show NewCitaWidget;
import 'package:flutter/material.dart';

class NewCitaModel extends FlutterFlowModel<NewCitaWidget> {
  ///  Local state fields for this page.

  bool clientaSeleccionada = false;

  DocumentReference? clienteSeleccionadoRef;

  String clienteNombreCompleto = 'Sin Datos';

  String clienteTelefono = '+12345678901';

  List<ServicioSeleccionStruct> catalogoServiciosPrueba = [];
  void addToCatalogoServiciosPrueba(ServicioSeleccionStruct item) =>
      catalogoServiciosPrueba.add(item);
  void removeFromCatalogoServiciosPrueba(ServicioSeleccionStruct item) =>
      catalogoServiciosPrueba.remove(item);
  void removeAtIndexFromCatalogoServiciosPrueba(int index) =>
      catalogoServiciosPrueba.removeAt(index);
  void insertAtIndexInCatalogoServiciosPrueba(
          int index, ServicioSeleccionStruct item) =>
      catalogoServiciosPrueba.insert(index, item);
  void updateCatalogoServiciosPruebaAtIndex(
          int index, Function(ServicioSeleccionStruct) updateFn) =>
      catalogoServiciosPrueba[index] = updateFn(catalogoServiciosPrueba[index]);

  List<DocumentReference> serviciosSeleccionados = [];
  void addToServiciosSeleccionados(DocumentReference item) =>
      serviciosSeleccionados.add(item);
  void removeFromServiciosSeleccionados(DocumentReference item) =>
      serviciosSeleccionados.remove(item);
  void removeAtIndexFromServiciosSeleccionados(int index) =>
      serviciosSeleccionados.removeAt(index);
  void insertAtIndexInServiciosSeleccionados(
          int index, DocumentReference item) =>
      serviciosSeleccionados.insert(index, item);
  void updateServiciosSeleccionadosAtIndex(
          int index, Function(DocumentReference) updateFn) =>
      serviciosSeleccionados[index] = updateFn(serviciosSeleccionados[index]);

  DocumentReference? personalSeleccionadoRef;

  int duracionTotal = 0;

  int subtotal = 0;

  double tasaIVA = 13.0;

  int montoIVA = 0;

  int totalEstimado = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in NewCita widget.
  ConfiguracionRecord? finanzasIVA;
  // Model for EncabezadoPagina component.
  late EncabezadoPaginaModel encabezadoPaginaModel;
  // Model for EncabezadoSeccion component.
  late EncabezadoSeccionModel encabezadoSeccionModel1;
  // State field(s) for DropDown widget.
  String? dropDownValue1;
  FormFieldController<String>? dropDownValueController1;
  List<ClientasRecord>? dropDownPreviousSnapshot1;
  // Stores action output result for [Firestore Query - Query a collection] action in DropDown widget.
  ClientasRecord? clientaRef;
  // Model for EncabezadoSeccion component.
  late EncabezadoSeccionModel encabezadoSeccionModel2;
  // State field(s) for DropDown widget.
  List<String>? dropDownValue2;
  FormFieldController<List<String>>? dropDownValueController2;
  List<ServiciosRecord>? dropDownPreviousSnapshot2;
  // Stores action output result for [Firestore Query - Query a collection] action in DropDown widget.
  List<ServiciosRecord>? serviciosSelec;
  // Model for EncabezadoSeccion component.
  late EncabezadoSeccionModel encabezadoSeccionModel3;
  // State field(s) for DropDown widget.
  String? dropDownValue3;
  FormFieldController<String>? dropDownValueController3;
  List<UsuariosRecord>? dropDownPreviousSnapshot3;
  // Stores action output result for [Firestore Query - Query a collection] action in DropDown widget.
  UsuariosRecord? empleadoRef;
  // Model for EncabezadoSeccion component.
  late EncabezadoSeccionModel encabezadoSeccionModel4;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // Model for EncabezadoSeccion component.
  late EncabezadoSeccionModel encabezadoSeccionModel5;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  // Model for EncabezadoSeccion component.
  late EncabezadoSeccionModel encabezadoSeccionModel6;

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
    encabezadoSeccionModel6 =
        createModel(context, () => EncabezadoSeccionModel());
  }

  @override
  void dispose() {
    encabezadoPaginaModel.dispose();
    encabezadoSeccionModel1.dispose();
    encabezadoSeccionModel2.dispose();
    encabezadoSeccionModel3.dispose();
    encabezadoSeccionModel4.dispose();
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    encabezadoSeccionModel5.dispose();
    textFieldFocusNode3?.dispose();
    textController3?.dispose();

    encabezadoSeccionModel6.dispose();
  }

  /// Action blocks.
  Future recalcularResumenCita(BuildContext context) async {
    duracionTotal = functions.calcularDuracionTotal(serviciosSeleccionados
        .map((e) => e.duracionMinutos)
        .toList()
        .toList())!;
    updatePage(() {});
    subtotal = functions.calcularSubtotal(serviciosSeleccionados
        .map((e) => e.precioServicios)
        .toList()
        .toList())!;
    updatePage(() {});
    montoIVA = functions.calcularIVA(subtotal, tasaIVA)!;
    updatePage(() {});
    totalEstimado = subtotal + montoIVA;
    updatePage(() {});
  }
}
