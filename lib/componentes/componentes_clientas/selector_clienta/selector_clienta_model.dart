import '/componentes/componentes_clientas/cliente_item/cliente_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'selector_clienta_widget.dart' show SelectorClientaWidget;
import 'package:flutter/material.dart';

class SelectorClientaModel extends FlutterFlowModel<SelectorClientaWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for buscarClienta widget.
  FocusNode? buscarClientaFocusNode;
  TextEditingController? buscarClientaTextController;
  String? Function(BuildContext, String?)? buscarClientaTextControllerValidator;
  // Model for ClienteItem component.
  late ClienteItemModel clienteItemModel1;
  // Model for ClienteItem component.
  late ClienteItemModel clienteItemModel2;

  @override
  void initState(BuildContext context) {
    clienteItemModel1 = createModel(context, () => ClienteItemModel());
    clienteItemModel2 = createModel(context, () => ClienteItemModel());
  }

  @override
  void dispose() {
    buscarClientaFocusNode?.dispose();
    buscarClientaTextController?.dispose();

    clienteItemModel1.dispose();
    clienteItemModel2.dispose();
  }
}
