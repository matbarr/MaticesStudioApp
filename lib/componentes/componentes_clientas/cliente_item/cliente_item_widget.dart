import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'cliente_item_model.dart';
export 'cliente_item_model.dart';

class ClienteItemWidget extends StatefulWidget {
  const ClienteItemWidget({
    super.key,
    required this.nombreCompleto,
    required this.telefono,
    this.seleccionado,
    this.accionSeleccionar,
  });

  final String? nombreCompleto;
  final String? telefono;
  final bool? seleccionado;
  final Future Function()? accionSeleccionar;

  @override
  State<ClienteItemWidget> createState() => _ClienteItemWidgetState();
}

class _ClienteItemWidgetState extends State<ClienteItemWidget> {
  late ClienteItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ClienteItemModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 10.0),
      child: InkWell(
        splashColor: Colors.transparent,
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () async {
          await widget.accionSeleccionar?.call();
        },
        child: Container(
          width: MediaQuery.sizeOf(context).width * 1.0,
          constraints: BoxConstraints(
            minHeight: 70.0,
          ),
          decoration: BoxDecoration(
            color: widget.seleccionado!
                ? Color(0xFFF7E9EF)
                : FlutterFlowTheme.of(context).cardColor,
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(
              color: widget.seleccionado!
                  ? FlutterFlowTheme.of(context).colorPrincipalTextos
                  : FlutterFlowTheme.of(context).colorBorde,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(6.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment:
                  (FFMainAxisAlignment.spaceBetween).flutterValue,
              children: [
                Expanded(
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 8.0, 0.0),
                        child: Container(
                          width: 44.0,
                          height: 44.0,
                          decoration: BoxDecoration(
                            color: Color(0xFFEADCE2),
                            borderRadius: BorderRadius.circular(22.0),
                          ),
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Text(
                            valueOrDefault<String>(
                              functions
                                  .obtenerIniciales(widget.nombreCompleto!),
                              'ND',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .colorPrincipalTextos,
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.center).flutterValue,
                          crossAxisAlignment:
                              (FFCrossAxisAlignment.start).flutterValue,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              valueOrDefault<String>(
                                widget.nombreCompleto,
                                'Nombre',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .colorPrincipalTextos,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Icon(
                                  Icons.phone_rounded,
                                  color: FlutterFlowTheme.of(context)
                                      .colorSecundarioTextos,
                                  size: 14.0,
                                ),
                                Text(
                                  valueOrDefault<String>(
                                    widget.telefono,
                                    'telefono',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .colorSecundarioTextos,
                                        fontSize: 12.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ],
                            ),
                          ].divide(SizedBox(height: 4.0)),
                        ),
                      ),
                    ],
                  ),
                ),
                Stack(
                  children: [
                    if (widget.seleccionado == false)
                      Align(
                        alignment: AlignmentDirectional(1.0, 0.0),
                        child: Icon(
                          Icons.chevron_right,
                          color:
                              FlutterFlowTheme.of(context).colorPrincipalTextos,
                          size: 20.0,
                        ),
                      ),
                    if (widget.seleccionado == true)
                      Align(
                        alignment: AlignmentDirectional(1.0, 0.0),
                        child: Icon(
                          Icons.check_circle_outlined,
                          color: FlutterFlowTheme.of(context).success,
                          size: 20.0,
                        ),
                      ),
                  ],
                ),
              ].divide(SizedBox(width: 12.0)),
            ),
          ),
        ),
      ),
    );
  }
}
