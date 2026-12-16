import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'cliente_seleccionado_card_model.dart';
export 'cliente_seleccionado_card_model.dart';

class ClienteSeleccionadoCardWidget extends StatefulWidget {
  const ClienteSeleccionadoCardWidget({
    super.key,
    bool? tieneCliente,
    this.nombreCompleto,
    this.telefono,
    this.accionSeleccionar,
    this.accionNuevaClienta,
    this.accionCambiar,
    this.accionQuitar,
  }) : this.tieneCliente = tieneCliente ?? true;

  final bool tieneCliente;
  final String? nombreCompleto;
  final String? telefono;
  final Future Function()? accionSeleccionar;
  final Future Function()? accionNuevaClienta;
  final Future Function()? accionCambiar;
  final Future Function()? accionQuitar;

  @override
  State<ClienteSeleccionadoCardWidget> createState() =>
      _ClienteSeleccionadoCardWidgetState();
}

class _ClienteSeleccionadoCardWidgetState
    extends State<ClienteSeleccionadoCardWidget> {
  late ClienteSeleccionadoCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ClienteSeleccionadoCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
