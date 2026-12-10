import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class HistorialCambiosRecord extends FirestoreRecord {
  HistorialCambiosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "tipoCambio" field.
  String? _tipoCambio;
  String get tipoCambio => _tipoCambio ?? '';
  bool hasTipoCambio() => _tipoCambio != null;

  // "estadoAnterior" field.
  String? _estadoAnterior;
  String get estadoAnterior => _estadoAnterior ?? '';
  bool hasEstadoAnterior() => _estadoAnterior != null;

  // "estadoNuevo" field.
  String? _estadoNuevo;
  String get estadoNuevo => _estadoNuevo ?? '';
  bool hasEstadoNuevo() => _estadoNuevo != null;

  // "fechaInicioAnterior" field.
  DateTime? _fechaInicioAnterior;
  DateTime? get fechaInicioAnterior => _fechaInicioAnterior;
  bool hasFechaInicioAnterior() => _fechaInicioAnterior != null;

  // "fechaInicioNueva" field.
  DateTime? _fechaInicioNueva;
  DateTime? get fechaInicioNueva => _fechaInicioNueva;
  bool hasFechaInicioNueva() => _fechaInicioNueva != null;

  // "fechaFinAnterior" field.
  DateTime? _fechaFinAnterior;
  DateTime? get fechaFinAnterior => _fechaFinAnterior;
  bool hasFechaFinAnterior() => _fechaFinAnterior != null;

  // "fechaFinNueva" field.
  DateTime? _fechaFinNueva;
  DateTime? get fechaFinNueva => _fechaFinNueva;
  bool hasFechaFinNueva() => _fechaFinNueva != null;

  // "empleadoAnteriorRef" field.
  DocumentReference? _empleadoAnteriorRef;
  DocumentReference? get empleadoAnteriorRef => _empleadoAnteriorRef;
  bool hasEmpleadoAnteriorRef() => _empleadoAnteriorRef != null;

  // "empleadoNuevoRef" field.
  DocumentReference? _empleadoNuevoRef;
  DocumentReference? get empleadoNuevoRef => _empleadoNuevoRef;
  bool hasEmpleadoNuevoRef() => _empleadoNuevoRef != null;

  // "realizadoPor" field.
  String? _realizadoPor;
  String get realizadoPor => _realizadoPor ?? '';
  bool hasRealizadoPor() => _realizadoPor != null;

  // "tipoActor" field.
  String? _tipoActor;
  String get tipoActor => _tipoActor ?? '';
  bool hasTipoActor() => _tipoActor != null;

  // "motivo" field.
  String? _motivo;
  String get motivo => _motivo ?? '';
  bool hasMotivo() => _motivo != null;

  // "fechaCambio" field.
  DateTime? _fechaCambio;
  DateTime? get fechaCambio => _fechaCambio;
  bool hasFechaCambio() => _fechaCambio != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _tipoCambio = snapshotData['tipoCambio'] as String?;
    _estadoAnterior = snapshotData['estadoAnterior'] as String?;
    _estadoNuevo = snapshotData['estadoNuevo'] as String?;
    _fechaInicioAnterior = snapshotData['fechaInicioAnterior'] as DateTime?;
    _fechaInicioNueva = snapshotData['fechaInicioNueva'] as DateTime?;
    _fechaFinAnterior = snapshotData['fechaFinAnterior'] as DateTime?;
    _fechaFinNueva = snapshotData['fechaFinNueva'] as DateTime?;
    _empleadoAnteriorRef =
        snapshotData['empleadoAnteriorRef'] as DocumentReference?;
    _empleadoNuevoRef = snapshotData['empleadoNuevoRef'] as DocumentReference?;
    _realizadoPor = snapshotData['realizadoPor'] as String?;
    _tipoActor = snapshotData['tipoActor'] as String?;
    _motivo = snapshotData['motivo'] as String?;
    _fechaCambio = snapshotData['fechaCambio'] as DateTime?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('historialCambios')
          : FirebaseFirestore.instance.collectionGroup('historialCambios');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('historialCambios').doc(id);

  static Stream<HistorialCambiosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => HistorialCambiosRecord.fromSnapshot(s));

  static Future<HistorialCambiosRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => HistorialCambiosRecord.fromSnapshot(s));

  static HistorialCambiosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      HistorialCambiosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static HistorialCambiosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      HistorialCambiosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'HistorialCambiosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is HistorialCambiosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createHistorialCambiosRecordData({
  String? tipoCambio,
  String? estadoAnterior,
  String? estadoNuevo,
  DateTime? fechaInicioAnterior,
  DateTime? fechaInicioNueva,
  DateTime? fechaFinAnterior,
  DateTime? fechaFinNueva,
  DocumentReference? empleadoAnteriorRef,
  DocumentReference? empleadoNuevoRef,
  String? realizadoPor,
  String? tipoActor,
  String? motivo,
  DateTime? fechaCambio,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'tipoCambio': tipoCambio,
      'estadoAnterior': estadoAnterior,
      'estadoNuevo': estadoNuevo,
      'fechaInicioAnterior': fechaInicioAnterior,
      'fechaInicioNueva': fechaInicioNueva,
      'fechaFinAnterior': fechaFinAnterior,
      'fechaFinNueva': fechaFinNueva,
      'empleadoAnteriorRef': empleadoAnteriorRef,
      'empleadoNuevoRef': empleadoNuevoRef,
      'realizadoPor': realizadoPor,
      'tipoActor': tipoActor,
      'motivo': motivo,
      'fechaCambio': fechaCambio,
    }.withoutNulls,
  );

  return firestoreData;
}

class HistorialCambiosRecordDocumentEquality
    implements Equality<HistorialCambiosRecord> {
  const HistorialCambiosRecordDocumentEquality();

  @override
  bool equals(HistorialCambiosRecord? e1, HistorialCambiosRecord? e2) {
    return e1?.tipoCambio == e2?.tipoCambio &&
        e1?.estadoAnterior == e2?.estadoAnterior &&
        e1?.estadoNuevo == e2?.estadoNuevo &&
        e1?.fechaInicioAnterior == e2?.fechaInicioAnterior &&
        e1?.fechaInicioNueva == e2?.fechaInicioNueva &&
        e1?.fechaFinAnterior == e2?.fechaFinAnterior &&
        e1?.fechaFinNueva == e2?.fechaFinNueva &&
        e1?.empleadoAnteriorRef == e2?.empleadoAnteriorRef &&
        e1?.empleadoNuevoRef == e2?.empleadoNuevoRef &&
        e1?.realizadoPor == e2?.realizadoPor &&
        e1?.tipoActor == e2?.tipoActor &&
        e1?.motivo == e2?.motivo &&
        e1?.fechaCambio == e2?.fechaCambio;
  }

  @override
  int hash(HistorialCambiosRecord? e) => const ListEquality().hash([
        e?.tipoCambio,
        e?.estadoAnterior,
        e?.estadoNuevo,
        e?.fechaInicioAnterior,
        e?.fechaInicioNueva,
        e?.fechaFinAnterior,
        e?.fechaFinNueva,
        e?.empleadoAnteriorRef,
        e?.empleadoNuevoRef,
        e?.realizadoPor,
        e?.tipoActor,
        e?.motivo,
        e?.fechaCambio
      ]);

  @override
  bool isValidKey(Object? o) => o is HistorialCambiosRecord;
}
