// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

class ServicioSeleccionStruct extends FFFirebaseStruct {
  ServicioSeleccionStruct({
    String? idServicio,
    DocumentReference? servicioRef,
    String? nombreServicio,
    String? categoriaServicio,
    int? duracionMinutos,
    int? precioServicios,
    String? imagenServicio,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _idServicio = idServicio,
        _servicioRef = servicioRef,
        _nombreServicio = nombreServicio,
        _categoriaServicio = categoriaServicio,
        _duracionMinutos = duracionMinutos,
        _precioServicios = precioServicios,
        _imagenServicio = imagenServicio,
        super(firestoreUtilData);

  // "idServicio" field.
  String? _idServicio;
  String get idServicio => _idServicio ?? '';
  set idServicio(String? val) => _idServicio = val;

  bool hasIdServicio() => _idServicio != null;

  // "servicioRef" field.
  DocumentReference? _servicioRef;
  DocumentReference? get servicioRef => _servicioRef;
  set servicioRef(DocumentReference? val) => _servicioRef = val;

  bool hasServicioRef() => _servicioRef != null;

  // "nombreServicio" field.
  String? _nombreServicio;
  String get nombreServicio => _nombreServicio ?? '';
  set nombreServicio(String? val) => _nombreServicio = val;

  bool hasNombreServicio() => _nombreServicio != null;

  // "categoriaServicio" field.
  String? _categoriaServicio;
  String get categoriaServicio => _categoriaServicio ?? '';
  set categoriaServicio(String? val) => _categoriaServicio = val;

  bool hasCategoriaServicio() => _categoriaServicio != null;

  // "duracionMinutos" field.
  int? _duracionMinutos;
  int get duracionMinutos => _duracionMinutos ?? 0;
  set duracionMinutos(int? val) => _duracionMinutos = val;

  void incrementDuracionMinutos(int amount) =>
      duracionMinutos = duracionMinutos + amount;

  bool hasDuracionMinutos() => _duracionMinutos != null;

  // "precioServicios" field.
  int? _precioServicios;
  int get precioServicios => _precioServicios ?? 0;
  set precioServicios(int? val) => _precioServicios = val;

  void incrementPrecioServicios(int amount) =>
      precioServicios = precioServicios + amount;

  bool hasPrecioServicios() => _precioServicios != null;

  // "imagenServicio" field.
  String? _imagenServicio;
  String get imagenServicio => _imagenServicio ?? '';
  set imagenServicio(String? val) => _imagenServicio = val;

  bool hasImagenServicio() => _imagenServicio != null;

  static ServicioSeleccionStruct fromMap(Map<String, dynamic> data) =>
      ServicioSeleccionStruct(
        idServicio: data['idServicio'] as String?,
        servicioRef: data['servicioRef'] as DocumentReference?,
        nombreServicio: data['nombreServicio'] as String?,
        categoriaServicio: data['categoriaServicio'] as String?,
        duracionMinutos: castToType<int>(data['duracionMinutos']),
        precioServicios: castToType<int>(data['precioServicios']),
        imagenServicio: data['imagenServicio'] as String?,
      );

  static ServicioSeleccionStruct? maybeFromMap(dynamic data) => data is Map
      ? ServicioSeleccionStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'idServicio': _idServicio,
        'servicioRef': _servicioRef,
        'nombreServicio': _nombreServicio,
        'categoriaServicio': _categoriaServicio,
        'duracionMinutos': _duracionMinutos,
        'precioServicios': _precioServicios,
        'imagenServicio': _imagenServicio,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'idServicio': serializeParam(
          _idServicio,
          ParamType.String,
        ),
        'servicioRef': serializeParam(
          _servicioRef,
          ParamType.DocumentReference,
        ),
        'nombreServicio': serializeParam(
          _nombreServicio,
          ParamType.String,
        ),
        'categoriaServicio': serializeParam(
          _categoriaServicio,
          ParamType.String,
        ),
        'duracionMinutos': serializeParam(
          _duracionMinutos,
          ParamType.int,
        ),
        'precioServicios': serializeParam(
          _precioServicios,
          ParamType.int,
        ),
        'imagenServicio': serializeParam(
          _imagenServicio,
          ParamType.String,
        ),
      }.withoutNulls;

  static ServicioSeleccionStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      ServicioSeleccionStruct(
        idServicio: deserializeParam(
          data['idServicio'],
          ParamType.String,
          false,
        ),
        servicioRef: deserializeParam(
          data['servicioRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['servicios'],
        ),
        nombreServicio: deserializeParam(
          data['nombreServicio'],
          ParamType.String,
          false,
        ),
        categoriaServicio: deserializeParam(
          data['categoriaServicio'],
          ParamType.String,
          false,
        ),
        duracionMinutos: deserializeParam(
          data['duracionMinutos'],
          ParamType.int,
          false,
        ),
        precioServicios: deserializeParam(
          data['precioServicios'],
          ParamType.int,
          false,
        ),
        imagenServicio: deserializeParam(
          data['imagenServicio'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ServicioSeleccionStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ServicioSeleccionStruct &&
        idServicio == other.idServicio &&
        servicioRef == other.servicioRef &&
        nombreServicio == other.nombreServicio &&
        categoriaServicio == other.categoriaServicio &&
        duracionMinutos == other.duracionMinutos &&
        precioServicios == other.precioServicios &&
        imagenServicio == other.imagenServicio;
  }

  @override
  int get hashCode => const ListEquality().hash([
        idServicio,
        servicioRef,
        nombreServicio,
        categoriaServicio,
        duracionMinutos,
        precioServicios,
        imagenServicio
      ]);
}

ServicioSeleccionStruct createServicioSeleccionStruct({
  String? idServicio,
  DocumentReference? servicioRef,
  String? nombreServicio,
  String? categoriaServicio,
  int? duracionMinutos,
  int? precioServicios,
  String? imagenServicio,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ServicioSeleccionStruct(
      idServicio: idServicio,
      servicioRef: servicioRef,
      nombreServicio: nombreServicio,
      categoriaServicio: categoriaServicio,
      duracionMinutos: duracionMinutos,
      precioServicios: precioServicios,
      imagenServicio: imagenServicio,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ServicioSeleccionStruct? updateServicioSeleccionStruct(
  ServicioSeleccionStruct? servicioSeleccion, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    servicioSeleccion
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addServicioSeleccionStructData(
  Map<String, dynamic> firestoreData,
  ServicioSeleccionStruct? servicioSeleccion,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (servicioSeleccion == null) {
    return;
  }
  if (servicioSeleccion.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && servicioSeleccion.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final servicioSeleccionData =
      getServicioSeleccionFirestoreData(servicioSeleccion, forFieldValue);
  final nestedData =
      servicioSeleccionData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = servicioSeleccion.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getServicioSeleccionFirestoreData(
  ServicioSeleccionStruct? servicioSeleccion, [
  bool forFieldValue = false,
]) {
  if (servicioSeleccion == null) {
    return {};
  }
  final firestoreData = mapToFirestore(servicioSeleccion.toMap());

  // Add any Firestore field values
  mapToFirestore(servicioSeleccion.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getServicioSeleccionListFirestoreData(
  List<ServicioSeleccionStruct>? servicioSeleccions,
) =>
    servicioSeleccions
        ?.map((e) => getServicioSeleccionFirestoreData(e, true))
        .toList() ??
    [];
