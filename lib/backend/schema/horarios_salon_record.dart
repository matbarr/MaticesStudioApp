import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HorariosSalonRecord extends FirestoreRecord {
  HorariosSalonRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "diaSemana" field.
  int? _diaSemana;
  int get diaSemana => _diaSemana ?? 0;
  bool hasDiaSemana() => _diaSemana != null;

  // "horaApertura" field.
  String? _horaApertura;
  String get horaApertura => _horaApertura ?? '';
  bool hasHoraApertura() => _horaApertura != null;

  // "horaCierre" field.
  String? _horaCierre;
  String get horaCierre => _horaCierre ?? '';
  bool hasHoraCierre() => _horaCierre != null;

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

  // "fechaActualizacion" field.
  DateTime? _fechaActualizacion;
  DateTime? get fechaActualizacion => _fechaActualizacion;
  bool hasFechaActualizacion() => _fechaActualizacion != null;

  // "actualizadoPor" field.
  DocumentReference? _actualizadoPor;
  DocumentReference? get actualizadoPor => _actualizadoPor;
  bool hasActualizadoPor() => _actualizadoPor != null;

  void _initializeFields() {
    _diaSemana = castToType<int>(snapshotData['diaSemana']);
    _horaApertura = snapshotData['horaApertura'] as String?;
    _horaCierre = snapshotData['horaCierre'] as String?;
    _activo = snapshotData['activo'] as bool?;
    _tieneDescanso = snapshotData['tieneDescanso'] as bool?;
    _horaInicioDescanso = snapshotData['horaInicioDescanso'] as String?;
    _horaFinDescanso = snapshotData['horaFinDescanso'] as String?;
    _observaciones = snapshotData['observaciones'] as String?;
    _fechaActualizacion = snapshotData['fechaActualizacion'] as DateTime?;
    _actualizadoPor = snapshotData['actualizadoPor'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('horarios_salon');

  static Stream<HorariosSalonRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => HorariosSalonRecord.fromSnapshot(s));

  static Future<HorariosSalonRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => HorariosSalonRecord.fromSnapshot(s));

  static HorariosSalonRecord fromSnapshot(DocumentSnapshot snapshot) =>
      HorariosSalonRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static HorariosSalonRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      HorariosSalonRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'HorariosSalonRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is HorariosSalonRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createHorariosSalonRecordData({
  int? diaSemana,
  String? horaApertura,
  String? horaCierre,
  bool? activo,
  bool? tieneDescanso,
  String? horaInicioDescanso,
  String? horaFinDescanso,
  String? observaciones,
  DateTime? fechaActualizacion,
  DocumentReference? actualizadoPor,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'diaSemana': diaSemana,
      'horaApertura': horaApertura,
      'horaCierre': horaCierre,
      'activo': activo,
      'tieneDescanso': tieneDescanso,
      'horaInicioDescanso': horaInicioDescanso,
      'horaFinDescanso': horaFinDescanso,
      'observaciones': observaciones,
      'fechaActualizacion': fechaActualizacion,
      'actualizadoPor': actualizadoPor,
    }.withoutNulls,
  );

  return firestoreData;
}

class HorariosSalonRecordDocumentEquality
    implements Equality<HorariosSalonRecord> {
  const HorariosSalonRecordDocumentEquality();

  @override
  bool equals(HorariosSalonRecord? e1, HorariosSalonRecord? e2) {
    return e1?.diaSemana == e2?.diaSemana &&
        e1?.horaApertura == e2?.horaApertura &&
        e1?.horaCierre == e2?.horaCierre &&
        e1?.activo == e2?.activo &&
        e1?.tieneDescanso == e2?.tieneDescanso &&
        e1?.horaInicioDescanso == e2?.horaInicioDescanso &&
        e1?.horaFinDescanso == e2?.horaFinDescanso &&
        e1?.observaciones == e2?.observaciones &&
        e1?.fechaActualizacion == e2?.fechaActualizacion &&
        e1?.actualizadoPor == e2?.actualizadoPor;
  }

  @override
  int hash(HorariosSalonRecord? e) => const ListEquality().hash([
        e?.diaSemana,
        e?.horaApertura,
        e?.horaCierre,
        e?.activo,
        e?.tieneDescanso,
        e?.horaInicioDescanso,
        e?.horaFinDescanso,
        e?.observaciones,
        e?.fechaActualizacion,
        e?.actualizadoPor
      ]);

  @override
  bool isValidKey(Object? o) => o is HorariosSalonRecord;
}
