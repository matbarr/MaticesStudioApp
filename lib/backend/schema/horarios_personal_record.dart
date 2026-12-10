import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HorariosPersonalRecord extends FirestoreRecord {
  HorariosPersonalRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "empleadoRef" field.
  DocumentReference? _empleadoRef;
  DocumentReference? get empleadoRef => _empleadoRef;
  bool hasEmpleadoRef() => _empleadoRef != null;

  // "diaSemana" field.
  int? _diaSemana;
  int get diaSemana => _diaSemana ?? 0;
  bool hasDiaSemana() => _diaSemana != null;

  // "horaInicio" field.
  String? _horaInicio;
  String get horaInicio => _horaInicio ?? '';
  bool hasHoraInicio() => _horaInicio != null;

  // "horaFin" field.
  String? _horaFin;
  String get horaFin => _horaFin ?? '';
  bool hasHoraFin() => _horaFin != null;

  // "activo" field.
  bool? _activo;
  bool get activo => _activo ?? false;
  bool hasActivo() => _activo != null;

  // "tieneDescanso" field.
  bool? _tieneDescanso;
  bool get tieneDescanso => _tieneDescanso ?? false;
  bool hasTieneDescanso() => _tieneDescanso != null;

  // "horaInicioDescanso" field.
  String? _horaInicioDescanso;
  String get horaInicioDescanso => _horaInicioDescanso ?? '';
  bool hasHoraInicioDescanso() => _horaInicioDescanso != null;

  // "horaFinDescanso" field.
  String? _horaFinDescanso;
  String get horaFinDescanso => _horaFinDescanso ?? '';
  bool hasHoraFinDescanso() => _horaFinDescanso != null;

  // "observaciones" field.
  String? _observaciones;
  String get observaciones => _observaciones ?? '';
  bool hasObservaciones() => _observaciones != null;

  // "requiereRevision" field.
  bool? _requiereRevision;
  bool get requiereRevision => _requiereRevision ?? false;
  bool hasRequiereRevision() => _requiereRevision != null;

  // "fechaActualizacion" field.
  DateTime? _fechaActualizacion;
  DateTime? get fechaActualizacion => _fechaActualizacion;
  bool hasFechaActualizacion() => _fechaActualizacion != null;

  // "actualizadoPor" field.
  DocumentReference? _actualizadoPor;
  DocumentReference? get actualizadoPor => _actualizadoPor;
  bool hasActualizadoPor() => _actualizadoPor != null;

  void _initializeFields() {
    _empleadoRef = snapshotData['empleadoRef'] as DocumentReference?;
    _diaSemana = castToType<int>(snapshotData['diaSemana']);
    _horaInicio = snapshotData['horaInicio'] as String?;
    _horaFin = snapshotData['horaFin'] as String?;
    _activo = snapshotData['activo'] as bool?;
    _tieneDescanso = snapshotData['tieneDescanso'] as bool?;
    _horaInicioDescanso = snapshotData['horaInicioDescanso'] as String?;
    _horaFinDescanso = snapshotData['horaFinDescanso'] as String?;
    _observaciones = snapshotData['observaciones'] as String?;
    _requiereRevision = snapshotData['requiereRevision'] as bool?;
    _fechaActualizacion = snapshotData['fechaActualizacion'] as DateTime?;
    _actualizadoPor = snapshotData['actualizadoPor'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('horarios_personal');

  static Stream<HorariosPersonalRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => HorariosPersonalRecord.fromSnapshot(s));

  static Future<HorariosPersonalRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => HorariosPersonalRecord.fromSnapshot(s));

  static HorariosPersonalRecord fromSnapshot(DocumentSnapshot snapshot) =>
      HorariosPersonalRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static HorariosPersonalRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      HorariosPersonalRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'HorariosPersonalRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is HorariosPersonalRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createHorariosPersonalRecordData({
  DocumentReference? empleadoRef,
  int? diaSemana,
  String? horaInicio,
  String? horaFin,
  bool? activo,
  bool? tieneDescanso,
  String? horaInicioDescanso,
  String? horaFinDescanso,
  String? observaciones,
  bool? requiereRevision,
  DateTime? fechaActualizacion,
  DocumentReference? actualizadoPor,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'empleadoRef': empleadoRef,
      'diaSemana': diaSemana,
      'horaInicio': horaInicio,
      'horaFin': horaFin,
      'activo': activo,
      'tieneDescanso': tieneDescanso,
      'horaInicioDescanso': horaInicioDescanso,
      'horaFinDescanso': horaFinDescanso,
      'observaciones': observaciones,
      'requiereRevision': requiereRevision,
      'fechaActualizacion': fechaActualizacion,
      'actualizadoPor': actualizadoPor,
    }.withoutNulls,
  );

  return firestoreData;
}

class HorariosPersonalRecordDocumentEquality
    implements Equality<HorariosPersonalRecord> {
  const HorariosPersonalRecordDocumentEquality();

  @override
  bool equals(HorariosPersonalRecord? e1, HorariosPersonalRecord? e2) {
    return e1?.empleadoRef == e2?.empleadoRef &&
        e1?.diaSemana == e2?.diaSemana &&
        e1?.horaInicio == e2?.horaInicio &&
        e1?.horaFin == e2?.horaFin &&
        e1?.activo == e2?.activo &&
        e1?.tieneDescanso == e2?.tieneDescanso &&
        e1?.horaInicioDescanso == e2?.horaInicioDescanso &&
        e1?.horaFinDescanso == e2?.horaFinDescanso &&
        e1?.observaciones == e2?.observaciones &&
        e1?.requiereRevision == e2?.requiereRevision &&
        e1?.fechaActualizacion == e2?.fechaActualizacion &&
        e1?.actualizadoPor == e2?.actualizadoPor;
  }

  @override
  int hash(HorariosPersonalRecord? e) => const ListEquality().hash([
        e?.empleadoRef,
        e?.diaSemana,
        e?.horaInicio,
        e?.horaFin,
        e?.activo,
        e?.tieneDescanso,
        e?.horaInicioDescanso,
        e?.horaFinDescanso,
        e?.observaciones,
        e?.requiereRevision,
        e?.fechaActualizacion,
        e?.actualizadoPor
      ]);

  @override
  bool isValidKey(Object? o) => o is HorariosPersonalRecord;
}
