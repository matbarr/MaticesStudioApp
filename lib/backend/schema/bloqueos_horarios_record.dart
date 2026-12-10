import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BloqueosHorariosRecord extends FirestoreRecord {
  BloqueosHorariosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "titulo" field.
  String? _titulo;
  String get titulo => _titulo ?? '';
  bool hasTitulo() => _titulo != null;

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  bool hasTipo() => _tipo != null;

  // "categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  bool hasCategoria() => _categoria != null;

  // "empleadoRef" field.
  DocumentReference? _empleadoRef;
  DocumentReference? get empleadoRef => _empleadoRef;
  bool hasEmpleadoRef() => _empleadoRef != null;

  // "fechaInicio" field.
  DateTime? _fechaInicio;
  DateTime? get fechaInicio => _fechaInicio;
  bool hasFechaInicio() => _fechaInicio != null;

  // "fechaFin" field.
  DateTime? _fechaFin;
  DateTime? get fechaFin => _fechaFin;
  bool hasFechaFin() => _fechaFin != null;

  // "diaCompleto" field.
  bool? _diaCompleto;
  bool get diaCompleto => _diaCompleto ?? false;
  bool hasDiaCompleto() => _diaCompleto != null;

  // "motivo" field.
  String? _motivo;
  String get motivo => _motivo ?? '';
  bool hasMotivo() => _motivo != null;

  // "activo" field.
  bool? _activo;
  bool get activo => _activo ?? false;
  bool hasActivo() => _activo != null;

  // "creadoPor" field.
  DocumentReference? _creadoPor;
  DocumentReference? get creadoPor => _creadoPor;
  bool hasCreadoPor() => _creadoPor != null;

  // "fechaCreacion" field.
  DateTime? _fechaCreacion;
  DateTime? get fechaCreacion => _fechaCreacion;
  bool hasFechaCreacion() => _fechaCreacion != null;

  // "fechaActualizacion" field.
  DateTime? _fechaActualizacion;
  DateTime? get fechaActualizacion => _fechaActualizacion;
  bool hasFechaActualizacion() => _fechaActualizacion != null;

  // "fechaDesactivacion" field.
  DateTime? _fechaDesactivacion;
  DateTime? get fechaDesactivacion => _fechaDesactivacion;
  bool hasFechaDesactivacion() => _fechaDesactivacion != null;

  // "motivoDesactivacion" field.
  String? _motivoDesactivacion;
  String get motivoDesactivacion => _motivoDesactivacion ?? '';
  bool hasMotivoDesactivacion() => _motivoDesactivacion != null;

  void _initializeFields() {
    _titulo = snapshotData['titulo'] as String?;
    _tipo = snapshotData['tipo'] as String?;
    _categoria = snapshotData['categoria'] as String?;
    _empleadoRef = snapshotData['empleadoRef'] as DocumentReference?;
    _fechaInicio = snapshotData['fechaInicio'] as DateTime?;
    _fechaFin = snapshotData['fechaFin'] as DateTime?;
    _diaCompleto = snapshotData['diaCompleto'] as bool?;
    _motivo = snapshotData['motivo'] as String?;
    _activo = snapshotData['activo'] as bool?;
    _creadoPor = snapshotData['creadoPor'] as DocumentReference?;
    _fechaCreacion = snapshotData['fechaCreacion'] as DateTime?;
    _fechaActualizacion = snapshotData['fechaActualizacion'] as DateTime?;
    _fechaDesactivacion = snapshotData['fechaDesactivacion'] as DateTime?;
    _motivoDesactivacion = snapshotData['motivoDesactivacion'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('bloqueos_horarios');

  static Stream<BloqueosHorariosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BloqueosHorariosRecord.fromSnapshot(s));

  static Future<BloqueosHorariosRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => BloqueosHorariosRecord.fromSnapshot(s));

  static BloqueosHorariosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      BloqueosHorariosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BloqueosHorariosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BloqueosHorariosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BloqueosHorariosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BloqueosHorariosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createBloqueosHorariosRecordData({
  String? titulo,
  String? tipo,
  String? categoria,
  DocumentReference? empleadoRef,
  DateTime? fechaInicio,
  DateTime? fechaFin,
  bool? diaCompleto,
  String? motivo,
  bool? activo,
  DocumentReference? creadoPor,
  DateTime? fechaCreacion,
  DateTime? fechaActualizacion,
  DateTime? fechaDesactivacion,
  String? motivoDesactivacion,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'titulo': titulo,
      'tipo': tipo,
      'categoria': categoria,
      'empleadoRef': empleadoRef,
      'fechaInicio': fechaInicio,
      'fechaFin': fechaFin,
      'diaCompleto': diaCompleto,
      'motivo': motivo,
      'activo': activo,
      'creadoPor': creadoPor,
      'fechaCreacion': fechaCreacion,
      'fechaActualizacion': fechaActualizacion,
      'fechaDesactivacion': fechaDesactivacion,
      'motivoDesactivacion': motivoDesactivacion,
    }.withoutNulls,
  );

  return firestoreData;
}

class BloqueosHorariosRecordDocumentEquality
    implements Equality<BloqueosHorariosRecord> {
  const BloqueosHorariosRecordDocumentEquality();

  @override
  bool equals(BloqueosHorariosRecord? e1, BloqueosHorariosRecord? e2) {
    return e1?.titulo == e2?.titulo &&
        e1?.tipo == e2?.tipo &&
        e1?.categoria == e2?.categoria &&
        e1?.empleadoRef == e2?.empleadoRef &&
        e1?.fechaInicio == e2?.fechaInicio &&
        e1?.fechaFin == e2?.fechaFin &&
        e1?.diaCompleto == e2?.diaCompleto &&
        e1?.motivo == e2?.motivo &&
        e1?.activo == e2?.activo &&
        e1?.creadoPor == e2?.creadoPor &&
        e1?.fechaCreacion == e2?.fechaCreacion &&
        e1?.fechaActualizacion == e2?.fechaActualizacion &&
        e1?.fechaDesactivacion == e2?.fechaDesactivacion &&
        e1?.motivoDesactivacion == e2?.motivoDesactivacion;
  }

  @override
  int hash(BloqueosHorariosRecord? e) => const ListEquality().hash([
        e?.titulo,
        e?.tipo,
        e?.categoria,
        e?.empleadoRef,
        e?.fechaInicio,
        e?.fechaFin,
        e?.diaCompleto,
        e?.motivo,
        e?.activo,
        e?.creadoPor,
        e?.fechaCreacion,
        e?.fechaActualizacion,
        e?.fechaDesactivacion,
        e?.motivoDesactivacion
      ]);

  @override
  bool isValidKey(Object? o) => o is BloqueosHorariosRecord;
}
