import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'servicio_seleccionado_card_model.dart';
export 'servicio_seleccionado_card_model.dart';

class ServicioSeleccionadoCardWidget extends StatefulWidget {
  const ServicioSeleccionadoCardWidget({
    super.key,
    String? nombreServicio,
    int? duracionMinutos,
    String? precioServicio,
    this.imagenServicio,
    this.accionQuitar,
  })  : this.nombreServicio = nombreServicio ?? 'Manicura semipermanente',
        this.duracionMinutos = duracionMinutos ?? 60,
        this.precioServicio = precioServicio ?? '12000';

  final String nombreServicio;
  final int duracionMinutos;
  final String precioServicio;
  final String? imagenServicio;
  final Future Function()? accionQuitar;

  @override
  State<ServicioSeleccionadoCardWidget> createState() =>
      _ServicioSeleccionadoCardWidgetState();
}

class _ServicioSeleccionadoCardWidgetState
    extends State<ServicioSeleccionadoCardWidget> {
  late ServicioSeleccionadoCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ServicioSeleccionadoCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12.0),
      child: Container(
        width: MediaQuery.sizeOf(context).width * 1.0,
        constraints: BoxConstraints(
          minHeight: 85.0,
        ),
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: FlutterFlowTheme.of(context).colorBorde,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(4.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Container(
                width: 48.0,
                height: 48.0,
                decoration: BoxDecoration(
                  color: Color(0xFFEADCE2),
                  borderRadius: BorderRadius.circular(10.0),
                ),
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Container(
                  width: MediaQuery.sizeOf(context).width * 1.0,
                  height: MediaQuery.sizeOf(context).height * 1.0,
                  child: Stack(
                    children: [
                      if (widget.imagenServicio == null ||
                          widget.imagenServicio == '')
                        Container(
                          width: 48.0,
                          height: 48.0,
                          decoration: BoxDecoration(
                            color: Color(0xFFEADCE2),
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: Icon(
                            Icons.auto_awesome_outlined,
                            color: FlutterFlowTheme.of(context)
                                .colorPrincipalTextos,
                            size: 24.0,
                          ),
                        ),
                      if (widget.imagenServicio != null &&
                          widget.imagenServicio != '')
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10.0),
                          child: Image.network(
                            widget.imagenServicio!,
                            width: 48.0,
                            height: 48.0,
                            fit: BoxFit.cover,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: (FFMainAxisAlignment.center).flutterValue,
                  crossAxisAlignment: (FFCrossAxisAlignment.start).flutterValue,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      widget.nombreServicio,
                      maxLines: 2,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context)
                                .colorPrincipalTextos,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.access_time,
                          color: FlutterFlowTheme.of(context)
                              .colorSecundarioTextos,
                          size: 14.0,
                        ),
                        Text(
                          functions
                              .convertirMinutosAHoras(widget.duracionMinutos),
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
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
                      ].divide(SizedBox(width: 4.0)),
                    ),
                    Text(
                      '₡${widget.precioServicio}',
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context)
                                .colorPrincipalTextos,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ].divide(SizedBox(height: 4.0)),
                ),
              ),
              FlutterFlowIconButton(
                borderRadius: 8.0,
                buttonSize: 44.0,
                hoverColor: FlutterFlowTheme.of(context).canceladaColor,
                hoverIconColor:
                    FlutterFlowTheme.of(context).colorPrincipalTextos,
                icon: Icon(
                  Icons.delete_outline,
                  color: FlutterFlowTheme.of(context).colorSecundarioTextos,
                  size: 20.0,
                ),
                onPressed: () async {
                  await widget.accionQuitar?.call();
                },
              ),
            ].divide(SizedBox(width: 8.0)),
          ),
        ),
      ),
    );
  }
}
