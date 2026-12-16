import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'encabezado_seccion_model.dart';
export 'encabezado_seccion_model.dart';

class EncabezadoSeccionWidget extends StatefulWidget {
  const EncabezadoSeccionWidget({
    super.key,
    required this.titulo,
    required this.icono,
    required this.mostrarAccion,
    this.textoAccion,
    this.accion,
  });

  final String? titulo;
  final Widget? icono;
  final bool? mostrarAccion;
  final String? textoAccion;
  final Future Function()? accion;

  @override
  State<EncabezadoSeccionWidget> createState() =>
      _EncabezadoSeccionWidgetState();
}

class _EncabezadoSeccionWidgetState extends State<EncabezadoSeccionWidget> {
  late EncabezadoSeccionModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EncabezadoSeccionModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: (FFMainAxisAlignment.spaceBetween).flutterValue,
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 4.0, 0.0),
              child: widget.icono!,
            ),
            Text(
              valueOrDefault<String>(
                widget.titulo,
                'Titulo',
              ),
              style: FlutterFlowTheme.of(context).bodyLarge.override(
                    font: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).colorPrincipalTextos,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w600,
                    fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                  ),
            ),
          ],
        ),
        if (widget.mostrarAccion ?? true)
          InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              await widget.accion?.call();
            },
            child: Text(
              valueOrDefault<String>(
                widget.textoAccion,
                'Accion',
              ),
              style: FlutterFlowTheme.of(context).bodyLarge.override(
                    font: GoogleFonts.inter(
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).colorSecundarioTextos,
                    fontSize: 14.0,
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyLarge.fontWeight,
                    fontStyle: FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                  ),
            ),
          ),
      ].divide(SizedBox(width: 8.0)),
    );
  }
}
