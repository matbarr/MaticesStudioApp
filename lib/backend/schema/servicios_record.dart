import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ServiciosRecord extends FirestoreRecord {
  ServiciosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  // "categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  bool hasCategoria() => _categoria != null;

  // "precioBase" field.
  double? _precioBase;
  double get precioBase => _precioBase ?? 0.0;
  bool hasPrecioBase() => _precioBase != null;

  // "duracionMinutos" field.
  int? _duracionMinutos;
  int get duracionMinutos => _duracionMinutos ?? 0;
  bool hasDuracionMinutos() => _duracionMinutos != null;

  // "activo" field.
  bool? _activo;
  bool get activo => _activo ?? false;
  bool hasActivo() => _activo != null;

  // "ordenVisualizacion" field.
  int? _ordenVisualizacion;
  int get ordenVisualizacion => _ordenVisualizacion ?? 0;
  bool hasOrdenVisualizacion() => _ordenVisualizacion != null;

  // "fechaCreacion" field.
  DateTime? _fechaCreacion;
  DateTime? get fechaCreacion => _fechaCreacion;
  bool hasFechaCreacion() => _fechaCreacion != null;

  // "fechaActualizacion" field.
  DateTime? _fechaActualizacion;
  DateTime? get fechaActualizacion => _fechaActualizacion;
  bool hasFechaActualizacion() => _fechaActualizacion != null;

  // "creadoPor" field.
  DocumentReference? _creadoPor;
  DocumentReference? get creadoPor => _creadoPor;
  bool hasCreadoPor() => _creadoPor != null;

  // "nombreNormalizado" field.
  String? _nombreNormalizado;
  String get nombreNormalizado => _nombreNormalizado ?? '';
  bool hasNombreNormalizado() => _nombreNormalizado != null;

  // "imagen" field.
  String? _imagen;
  String get imagen => _imagen ?? '';
  bool hasImagen() => _imagen != null;

  // "visibleCatalogo" field.
  bool? _visibleCatalogo;
  bool get visibleCatalogo => _visibleCatalogo ?? false;
  bool hasVisibleCatalogo() => _visibleCatalogo != null;

  // "fechaDesactivacion" field.
  DateTime? _fechaDesactivacion;
  DateTime? get fechaDesactivacion => _fechaDesactivacion;
  bool hasFechaDesactivacion() => _fechaDesactivacion != null;

  // "motivoDesactivacion" field.
  String? _motivoDesactivacion;
  String get motivoDesactivacion => _motivoDesactivacion ?? '';
  bool hasMotivoDesactivacion() => _motivoDesactivacion != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _descripcion = snapshotData['descripcion'] as String?;
    _categoria = snapshotData['categoria'] as String?;
    _precioBase = castToType<double>(snapshotData['precioBase']);
    _duracionMinutos = castToType<int>(snapshotData['duracionMinutos']);
    _activo = snapshotData['activo'] as bool?;
    _ordenVisualizacion = castToType<int>(snapshotData['ordenVisualizacion']);
    _fechaCreacion = snapshotData['fechaCreacion'] as DateTime?;
    _fechaActualizacion = snapshotData['fechaActualizacion'] as DateTime?;
    _creadoPor = snapshotData['creadoPor'] as DocumentReference?;
    _nombreNormalizado = snapshotData['nombreNormalizado'] as String?;
    _imagen = snapshotData['imagen'] as String?;
    _visibleCatalogo = snapshotData['visibleCatalogo'] as bool?;
    _fechaDesactivacion = snapshotData['fechaDesactivacion'] as DateTime?;
    _motivoDesactivacion = snapshotData['motivoDesactivacion'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('servicios');

  static Stream<ServiciosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ServiciosRecord.fromSnapshot(s));

  static Future<ServiciosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ServiciosRecord.fromSnapshot(s));

  static ServiciosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ServiciosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ServiciosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ServiciosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ServiciosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ServiciosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createServiciosRecordData({
  String? nombre,
  String? descripcion,
  String? categoria,
  double? precioBase,
  int? duracionMinutos,
  bool? activo,
  int? ordenVisualizacion,
  DateTime? fechaCreacion,
  DateTime? fechaActualizacion,
  DocumentReference? creadoPor,
  String? nombreNormalizado,
  String? imagen,
  bool? visibleCatalogo,
  DateTime? fechaDesactivacion,
  String? motivoDesactivacion,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'descripcion': descripcion,
      'categoria': categoria,
      'precioBase': precioBase,
      'duracionMinutos': duracionMinutos,
      'activo': activo,
      'ordenVisualizacion': ordenVisualizacion,
      'fechaCreacion': fechaCreacion,
      'fechaActualizacion': fechaActualizacion,
      'creadoPor': creadoPor,
      'nombreNormalizado': nombreNormalizado,
      'imagen': imagen,
      'visibleCatalogo': visibleCatalogo,
      'fechaDesactivacion': fechaDesactivacion,
      'motivoDesactivacion': motivoDesactivacion,
    }.withoutNulls,
  );

  return firestoreData;
}

class ServiciosRecordDocumentEquality implements Equality<ServiciosRecord> {
  const ServiciosRecordDocumentEquality();

  @override
  bool equals(ServiciosRecord? e1, ServiciosRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.descripcion == e2?.descripcion &&
        e1?.categoria == e2?.categoria &&
        e1?.precioBase == e2?.precioBase &&
        e1?.duracionMinutos == e2?.duracionMinutos &&
        e1?.activo == e2?.activo &&
        e1?.ordenVisualizacion == e2?.ordenVisualizacion &&
        e1?.fechaCreacion == e2?.fechaCreacion &&
        e1?.fechaActualizacion == e2?.fechaActualizacion &&
        e1?.creadoPor == e2?.creadoPor &&
        e1?.nombreNormalizado == e2?.nombreNormalizado &&
        e1?.imagen == e2?.imagen &&
        e1?.visibleCatalogo == e2?.visibleCatalogo &&
        e1?.fechaDesactivacion == e2?.fechaDesactivacion &&
        e1?.motivoDesactivacion == e2?.motivoDesactivacion;
  }

  @override
  int hash(ServiciosRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.descripcion,
        e?.categoria,
        e?.precioBase,
        e?.duracionMinutos,
        e?.activo,
        e?.ordenVisualizacion,
        e?.fechaCreacion,
        e?.fechaActualizacion,
        e?.creadoPor,
        e?.nombreNormalizado,
        e?.imagen,
        e?.visibleCatalogo,
        e?.fechaDesactivacion,
        e?.motivoDesactivacion
      ]);

  @override
  bool isValidKey(Object? o) => o is ServiciosRecord;
}
