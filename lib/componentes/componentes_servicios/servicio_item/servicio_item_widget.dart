import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'servicio_item_model.dart';
export 'servicio_item_model.dart';

class ServicioItemWidget extends StatefulWidget {
  const ServicioItemWidget({
    super.key,
    String? nombreServicio,
    String? categoriaServicio,
    int? duracionMinutos,
    String? precioServicio,
    this.imagenServicio,
    bool? seleccionado,
    this.accionSeleccionar,
  })  : this.nombreServicio = nombreServicio ?? 'Manicura semipermanente',
        this.categoriaServicio = categoriaServicio ?? 'Manicura',
        this.duracionMinutos = duracionMinutos ?? 60,
        this.precioServicio = precioServicio ?? '12000',
        this.seleccionado = seleccionado ?? false;

  final String nombreServicio;
  final String categoriaServicio;
  final int duracionMinutos;
  final String precioServicio;
  final String? imagenServicio;
  final bool seleccionado;
  final Future Function()? accionSeleccionar;

  @override
  State<ServicioItemWidget> createState() => _ServicioItemWidgetState();
}

class _ServicioItemWidgetState extends State<ServicioItemWidget> {
  late ServicioItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ServicioItemModel());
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
            minHeight: 110.0,
          ),
          decoration: BoxDecoration(
            color: widget.seleccionado == true
                ? Color(0xFFF0DCE5)
                : FlutterFlowTheme.of(context).cardColor,
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(
              color: widget.seleccionado == true
                  ? FlutterFlowTheme.of(context).botonesYEnlaces
                  : FlutterFlowTheme.of(context).colorBorde,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(4.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: [
                Container(
                  width: 64.0,
                  height: 64.0,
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
                            width: 64.0,
                            height: 64.0,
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
                              width: 64.0,
                              height: 64.0,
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
                    mainAxisAlignment:
                        (FFMainAxisAlignment.center).flutterValue,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.start).flutterValue,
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
                      Text(
                        widget.categoriaServicio,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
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
                            functions.convertirMinutosAHoras(
                                widget.duracionMinutos),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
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
                Container(
                  width: 28.0,
                  height: 28.0,
                  decoration: BoxDecoration(),
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Stack(
                    children: [
                      if (widget.seleccionado == false)
                        Icon(
                          Icons.radio_button_off,
                          color: FlutterFlowTheme.of(context)
                              .colorSecundarioTextos,
                          size: 24.0,
                        ),
                      if (widget.seleccionado == true)
                        Icon(
                          Icons.check_circle_outline,
                          color: FlutterFlowTheme.of(context).darkVibrantColor,
                          size: 24.0,
                        ),
                    ],
                  ),
                ),
              ].divide(SizedBox(width: 8.0)),
            ),
          ),
        ),
      ),
    );
  }
}
