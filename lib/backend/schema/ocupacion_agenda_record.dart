import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OcupacionAgendaRecord extends FirestoreRecord {
  OcupacionAgendaRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "empleadoRef" field.
  DocumentReference? _empleadoRef;
  DocumentReference? get empleadoRef => _empleadoRef;
  bool hasEmpleadoRef() => _empleadoRef != null;

  // "citaRef" field.
  DocumentReference? _citaRef;
  DocumentReference? get citaRef => _citaRef;
  bool hasCitaRef() => _citaRef != null;

  // "fechaInicioBloque" field.
  DateTime? _fechaInicioBloque;
  DateTime? get fechaInicioBloque => _fechaInicioBloque;
  bool hasFechaInicioBloque() => _fechaInicioBloque != null;

  // "fechaFinBloque" field.
  DateTime? _fechaFinBloque;
  DateTime? get fechaFinBloque => _fechaFinBloque;
  bool hasFechaFinBloque() => _fechaFinBloque != null;

  // "fechaCreacion" field.
  DateTime? _fechaCreacion;
  DateTime? get fechaCreacion => _fechaCreacion;
  bool hasFechaCreacion() => _fechaCreacion != null;

  void _initializeFields() {
    _empleadoRef = snapshotData['empleadoRef'] as DocumentReference?;
    _citaRef = snapshotData['citaRef'] as DocumentReference?;
    _fechaInicioBloque = snapshotData['fechaInicioBloque'] as DateTime?;
    _fechaFinBloque = snapshotData['fechaFinBloque'] as DateTime?;
    _fechaCreacion = snapshotData['fechaCreacion'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('ocupacionAgenda');

  static Stream<OcupacionAgendaRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => OcupacionAgendaRecord.fromSnapshot(s));

  static Future<OcupacionAgendaRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => OcupacionAgendaRecord.fromSnapshot(s));

  static OcupacionAgendaRecord fromSnapshot(DocumentSnapshot snapshot) =>
      OcupacionAgendaRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static OcupacionAgendaRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      OcupacionAgendaRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'OcupacionAgendaRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is OcupacionAgendaRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createOcupacionAgendaRecordData({
  DocumentReference? empleadoRef,
  DocumentReference? citaRef,
  DateTime? fechaInicioBloque,
  DateTime? fechaFinBloque,
  DateTime? fechaCreacion,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'empleadoRef': empleadoRef,
      'citaRef': citaRef,
      'fechaInicioBloque': fechaInicioBloque,
      'fechaFinBloque': fechaFinBloque,
      'fechaCreacion': fechaCreacion,
    }.withoutNulls,
  );

  return firestoreData;
}

class OcupacionAgendaRecordDocumentEquality
    implements Equality<OcupacionAgendaRecord> {
  const OcupacionAgendaRecordDocumentEquality();

  @override
  bool equals(OcupacionAgendaRecord? e1, OcupacionAgendaRecord? e2) {
    return e1?.empleadoRef == e2?.empleadoRef &&
        e1?.citaRef == e2?.citaRef &&
        e1?.fechaInicioBloque == e2?.fechaInicioBloque &&
        e1?.fechaFinBloque == e2?.fechaFinBloque &&
        e1?.fechaCreacion == e2?.fechaCreacion;
  }

  @override
  int hash(OcupacionAgendaRecord? e) => const ListEquality().hash([
        e?.empleadoRef,
        e?.citaRef,
        e?.fechaInicioBloque,
        e?.fechaFinBloque,
        e?.fechaCreacion
      ]);

  @override
  bool isValidKey(Object? o) => o is OcupacionAgendaRecord;
}
