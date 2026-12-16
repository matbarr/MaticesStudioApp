import '/flutter_flow/flutter_flow_util.dart';
import 'nueva_clienta_rapido_widget.dart' show NuevaClientaRapidoWidget;
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class NuevaClientaRapidoModel
    extends FlutterFlowModel<NuevaClientaRapidoWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextField-Nombre widget.
  FocusNode? textFieldNombreFocusNode;
  TextEditingController? textFieldNombreTextController;
  String? Function(BuildContext, String?)?
      textFieldNombreTextControllerValidator;
  // State field(s) for TextField-PApellido widget.
  FocusNode? textFieldPApellidoFocusNode;
  TextEditingController? textFieldPApellidoTextController;
  String? Function(BuildContext, String?)?
      textFieldPApellidoTextControllerValidator;
  // State field(s) for TextField-SApellido widget.
  FocusNode? textFieldSApellidoFocusNode;
  TextEditingController? textFieldSApellidoTextController;
  String? Function(BuildContext, String?)?
      textFieldSApellidoTextControllerValidator;
  // State field(s) for TextField-CodPais widget.
  FocusNode? textFieldCodPaisFocusNode;
  TextEditingController? textFieldCodPaisTextController;
  String? Function(BuildContext, String?)?
      textFieldCodPaisTextControllerValidator;
  // State field(s) for TextField-Telefono widget.
  FocusNode? textFieldTelefonoFocusNode;
  TextEditingController? textFieldTelefonoTextController;
  late MaskTextInputFormatter textFieldTelefonoMask;
  String? Function(BuildContext, String?)?
      textFieldTelefonoTextControllerValidator;
  // State field(s) for TextField-Correo widget.
  FocusNode? textFieldCorreoFocusNode;
  TextEditingController? textFieldCorreoTextController;
  String? Function(BuildContext, String?)?
      textFieldCorreoTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldNombreFocusNode?.dispose();
    textFieldNombreTextController?.dispose();

    textFieldPApellidoFocusNode?.dispose();
    textFieldPApellidoTextController?.dispose();

    textFieldSApellidoFocusNode?.dispose();
    textFieldSApellidoTextController?.dispose();

    textFieldCodPaisFocusNode?.dispose();
    textFieldCodPaisTextController?.dispose();

    textFieldTelefonoFocusNode?.dispose();
    textFieldTelefonoTextController?.dispose();

    textFieldCorreoFocusNode?.dispose();
    textFieldCorreoTextController?.dispose();
  }
}
