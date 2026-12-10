import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CitasRecord extends FirestoreRecord {
  CitasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "clienteRef" field.
  DocumentReference? _clienteRef;
  DocumentReference? get clienteRef => _clienteRef;
  bool hasClienteRef() => _clienteRef != null;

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

  // "duracionTotalMinutos" field.
  int? _duracionTotalMinutos;
  int get duracionTotalMinutos => _duracionTotalMinutos ?? 0;
  bool hasDuracionTotalMinutos() => _duracionTotalMinutos != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "origenReserva" field.
  String? _origenReserva;
  String get origenReserva => _origenReserva ?? '';
  bool hasOrigenReserva() => _origenReserva != null;

  // "observaciones" field.
  String? _observaciones;
  String get observaciones => _observaciones ?? '';
  bool hasObservaciones() => _observaciones != null;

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

  // "fechaCancelacion" field.
  DateTime? _fechaCancelacion;
  DateTime? get fechaCancelacion => _fechaCancelacion;
  bool hasFechaCancelacion() => _fechaCancelacion != null;

  // "motivoCancelacion" field.
  String? _motivoCancelacion;
  String get motivoCancelacion => _motivoCancelacion ?? '';
  bool hasMotivoCancelacion() => _motivoCancelacion != null;

  // "codigoCita" field.
  String? _codigoCita;
  String get codigoCita => _codigoCita ?? '';
  bool hasCodigoCita() => _codigoCita != null;

  // "fechaFinOcupacion" field.
  DateTime? _fechaFinOcupacion;
  DateTime? get fechaFinOcupacion => _fechaFinOcupacion;
  bool hasFechaFinOcupacion() => _fechaFinOcupacion != null;

  // "cantidadServicios" field.
  int? _cantidadServicios;
  int get cantidadServicios => _cantidadServicios ?? 0;
  bool hasCantidadServicios() => _cantidadServicios != null;

  // "fechaConfirmacion" field.
  DateTime? _fechaConfirmacion;
  DateTime? get fechaConfirmacion => _fechaConfirmacion;
  bool hasFechaConfirmacion() => _fechaConfirmacion != null;

  // "fechaFinalizacion" field.
  DateTime? _fechaFinalizacion;
  DateTime? get fechaFinalizacion => _fechaFinalizacion;
  bool hasFechaFinalizacion() => _fechaFinalizacion != null;

  // "versionAgenda" field.
  int? _versionAgenda;
  int get versionAgenda => _versionAgenda ?? 0;
  bool hasVersionAgenda() => _versionAgenda != null;

  // "requiereRevision" field.
  bool? _requiereRevision;
  bool get requiereRevision => _requiereRevision ?? false;
  bool hasRequiereRevision() => _requiereRevision != null;

  void _initializeFields() {
    _clienteRef = snapshotData['clienteRef'] as DocumentReference?;
    _empleadoRef = snapshotData['empleadoRef'] as DocumentReference?;
    _fechaInicio = snapshotData['fechaInicio'] as DateTime?;
    _fechaFin = snapshotData['fechaFin'] as DateTime?;
    _duracionTotalMinutos =
        castToType<int>(snapshotData['duracionTotalMinutos']);
    _estado = snapshotData['estado'] as String?;
    _origenReserva = snapshotData['origenReserva'] as String?;
    _observaciones = snapshotData['observaciones'] as String?;
    _fechaCreacion = snapshotData['fechaCreacion'] as DateTime?;
    _fechaActualizacion = snapshotData['fechaActualizacion'] as DateTime?;
    _creadoPor = snapshotData['creadoPor'] as DocumentReference?;
    _fechaCancelacion = snapshotData['fechaCancelacion'] as DateTime?;
    _motivoCancelacion = snapshotData['motivoCancelacion'] as String?;
    _codigoCita = snapshotData['codigoCita'] as String?;
    _fechaFinOcupacion = snapshotData['fechaFinOcupacion'] as DateTime?;
    _cantidadServicios = castToType<int>(snapshotData['cantidadServicios']);
    _fechaConfirmacion = snapshotData['fechaConfirmacion'] as DateTime?;
    _fechaFinalizacion = snapshotData['fechaFinalizacion'] as DateTime?;
    _versionAgenda = castToType<int>(snapshotData['versionAgenda']);
    _requiereRevision = snapshotData['requiereRevision'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('citas');

  static Stream<CitasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CitasRecord.fromSnapshot(s));

  static Future<CitasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CitasRecord.fromSnapshot(s));

  static CitasRecord fromSnapshot(DocumentSnapshot snapshot) => CitasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CitasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CitasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CitasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CitasRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createCitasRecordData({
  DocumentReference? clienteRef,
  DocumentReference? empleadoRef,
  DateTime? fechaInicio,
  DateTime? fechaFin,
  int? duracionTotalMinutos,
  String? estado,
  String? origenReserva,
  String? observaciones,
  DateTime? fechaCreacion,
  DateTime? fechaActualizacion,
  DocumentReference? creadoPor,
  DateTime? fechaCancelacion,
  String? motivoCancelacion,
  String? codigoCita,
  DateTime? fechaFinOcupacion,
  int? cantidadServicios,
  DateTime? fechaConfirmacion,
  DateTime? fechaFinalizacion,
  int? versionAgenda,
  bool? requiereRevision,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'clienteRef': clienteRef,
      'empleadoRef': empleadoRef,
      'fechaInicio': fechaInicio,
      'fechaFin': fechaFin,
      'duracionTotalMinutos': duracionTotalMinutos,
      'estado': estado,
      'origenReserva': origenReserva,
      'observaciones': observaciones,
      'fechaCreacion': fechaCreacion,
      'fechaActualizacion': fechaActualizacion,
      'creadoPor': creadoPor,
      'fechaCancelacion': fechaCancelacion,
      'motivoCancelacion': motivoCancelacion,
      'codigoCita': codigoCita,
      'fechaFinOcupacion': fechaFinOcupacion,
      'cantidadServicios': cantidadServicios,
      'fechaConfirmacion': fechaConfirmacion,
      'fechaFinalizacion': fechaFinalizacion,
      'versionAgenda': versionAgenda,
      'requiereRevision': requiereRevision,
    }.withoutNulls,
  );

  return firestoreData;
}

class CitasRecordDocumentEquality implements Equality<CitasRecord> {
  const CitasRecordDocumentEquality();

  @override
  bool equals(CitasRecord? e1, CitasRecord? e2) {
    return e1?.clienteRef == e2?.clienteRef &&
        e1?.empleadoRef == e2?.empleadoRef &&
        e1?.fechaInicio == e2?.fechaInicio &&
        e1?.fechaFin == e2?.fechaFin &&
        e1?.duracionTotalMinutos == e2?.duracionTotalMinutos &&
        e1?.estado == e2?.estado &&
        e1?.origenReserva == e2?.origenReserva &&
        e1?.observaciones == e2?.observaciones &&
        e1?.fechaCreacion == e2?.fechaCreacion &&
        e1?.fechaActualizacion == e2?.fechaActualizacion &&
        e1?.creadoPor == e2?.creadoPor &&
        e1?.fechaCancelacion == e2?.fechaCancelacion &&
        e1?.motivoCancelacion == e2?.motivoCancelacion &&
        e1?.codigoCita == e2?.codigoCita &&
        e1?.fechaFinOcupacion == e2?.fechaFinOcupacion &&
        e1?.cantidadServicios == e2?.cantidadServicios &&
        e1?.fechaConfirmacion == e2?.fechaConfirmacion &&
        e1?.fechaFinalizacion == e2?.fechaFinalizacion &&
        e1?.versionAgenda == e2?.versionAgenda &&
        e1?.requiereRevision == e2?.requiereRevision;
  }

  @override
  int hash(CitasRecord? e) => const ListEquality().hash([
        e?.clienteRef,
        e?.empleadoRef,
        e?.fechaInicio,
        e?.fechaFin,
        e?.duracionTotalMinutos,
        e?.estado,
        e?.origenReserva,
        e?.observaciones,
        e?.fechaCreacion,
        e?.fechaActualizacion,
        e?.creadoPor,
        e?.fechaCancelacion,
        e?.motivoCancelacion,
        e?.codigoCita,
        e?.fechaFinOcupacion,
        e?.cantidadServicios,
        e?.fechaConfirmacion,
        e?.fechaFinalizacion,
        e?.versionAgenda,
        e?.requiereRevision
      ]);

  @override
  bool isValidKey(Object? o) => o is CitasRecord;
}
