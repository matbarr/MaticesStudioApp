import '/backend/backend.dart';
import '/componentes/componentes_clientas/cliente_seleccionado_card/cliente_seleccionado_card_widget.dart';
import '/componentes/encabezados/encabezado_pagina/encabezado_pagina_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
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

  List<ServicioSeleccionStruct> serviciosSeleccionados = [];
  void addToServiciosSeleccionados(ServicioSeleccionStruct item) =>
      serviciosSeleccionados.add(item);
  void removeFromServiciosSeleccionados(ServicioSeleccionStruct item) =>
      serviciosSeleccionados.remove(item);
  void removeAtIndexFromServiciosSeleccionados(int index) =>
      serviciosSeleccionados.removeAt(index);
  void insertAtIndexInServiciosSeleccionados(
          int index, ServicioSeleccionStruct item) =>
      serviciosSeleccionados.insert(index, item);
  void updateServiciosSeleccionadosAtIndex(
          int index, Function(ServicioSeleccionStruct) updateFn) =>
      serviciosSeleccionados[index] = updateFn(serviciosSeleccionados[index]);

  ///  State fields for stateful widgets in this page.

  // Model for EncabezadoPagina component.
  late EncabezadoPaginaModel encabezadoPaginaModel;
  // Model for ClienteSeleccionadoCard component.
  late ClienteSeleccionadoCardModel clienteSeleccionadoCardModel;

  @override
  void initState(BuildContext context) {
    encabezadoPaginaModel = createModel(context, () => EncabezadoPaginaModel());
    clienteSeleccionadoCardModel =
        createModel(context, () => ClienteSeleccionadoCardModel());
  }

  @override
  void dispose() {
    encabezadoPaginaModel.dispose();
    clienteSeleccionadoCardModel.dispose();
  }
}
