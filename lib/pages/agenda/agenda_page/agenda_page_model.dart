import '/componentes/menu/menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'agenda_page_widget.dart' show AgendaPageWidget;
import 'package:flutter/material.dart';

class AgendaPageModel extends FlutterFlowModel<AgendaPageWidget> {
  ///  Local state fields for this page.

  DateTime? fechaSeleccionada;

  DateTime? inicioSemana;

  List<DateTime> fechasSemana = [];
  void addToFechasSemana(DateTime item) => fechasSemana.add(item);
  void removeFromFechasSemana(DateTime item) => fechasSemana.remove(item);
  void removeAtIndexFromFechasSemana(int index) => fechasSemana.removeAt(index);
  void insertAtIndexInFechasSemana(int index, DateTime item) =>
      fechasSemana.insert(index, item);
  void updateFechasSemanaAtIndex(int index, Function(DateTime) updateFn) =>
      fechasSemana[index] = updateFn(fechasSemana[index]);

  ///  State fields for stateful widgets in this page.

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
