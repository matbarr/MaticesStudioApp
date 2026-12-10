import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PagosRecord extends FirestoreRecord {
  PagosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "monto" field.
  double? _monto;
  double get monto => _monto ?? 0.0;
  bool hasMonto() => _monto != null;

  // "metodo" field.
  String? _metodo;
  String get metodo => _metodo ?? '';
  bool hasMetodo() => _metodo != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "cuenta" field.
  DocumentReference? _cuenta;
  DocumentReference? get cuenta => _cuenta;
  bool hasCuenta() => _cuenta != null;

  // "codigoPago" field.
  String? _codigoPago;
  String get codigoPago => _codigoPago ?? '';
  bool hasCodigoPago() => _codigoPago != null;

  // "cuentaRef" field.
  DocumentReference? _cuentaRef;
  DocumentReference? get cuentaRef => _cuentaRef;
  bool hasCuentaRef() => _cuentaRef != null;

  // "clienteRef" field.
  DocumentReference? _clienteRef;
  DocumentReference? get clienteRef => _clienteRef;
  bool hasClienteRef() => _clienteRef != null;

  // "metodoPago" field.
  String? _metodoPago;
  String get metodoPago => _metodoPago ?? '';
  bool hasMetodoPago() => _metodoPago != null;

  // "referenciaSinpe" field.
  String? _referenciaSinpe;
  String get referenciaSinpe => _referenciaSinpe ?? '';
  bool hasReferenciaSinpe() => _referenciaSinpe != null;

  // "fechaPago" field.
  DateTime? _fechaPago;
  DateTime? get fechaPago => _fechaPago;
  bool hasFechaPago() => _fechaPago != null;

  // "registradoPor" field.
  DocumentReference? _registradoPor;
  DocumentReference? get registradoPor => _registradoPor;
  bool hasRegistradoPor() => _registradoPor != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "observaciones" field.
  String? _observaciones;
  String get observaciones => _observaciones ?? '';
  bool hasObservaciones() => _observaciones != null;

  // "fechaRegistro" field.
  DateTime? _fechaRegistro;
  DateTime? get fechaRegistro => _fechaRegistro;
  bool hasFechaRegistro() => _fechaRegistro != null;

  // "fechaActualizacion" field.
  DateTime? _fechaActualizacion;
  DateTime? get fechaActualizacion => _fechaActualizacion;
  bool hasFechaActualizacion() => _fechaActualizacion != null;

  // "fechaAnulacion" field.
  DateTime? _fechaAnulacion;
  DateTime? get fechaAnulacion => _fechaAnulacion;
  bool hasFechaAnulacion() => _fechaAnulacion != null;

  // "motivoAnulacion" field.
  String? _motivoAnulacion;
  String get motivoAnulacion => _motivoAnulacion ?? '';
  bool hasMotivoAnulacion() => _motivoAnulacion != null;

  // "anuladoPor" field.
  DocumentReference? _anuladoPor;
  DocumentReference? get anuladoPor => _anuladoPor;
  bool hasAnuladoPor() => _anuladoPor != null;

  void _initializeFields() {
    _monto = castToType<double>(snapshotData['monto']);
    _metodo = snapshotData['metodo'] as String?;
    _fecha = snapshotData['fecha'] as DateTime?;
    _cuenta = snapshotData['cuenta'] as DocumentReference?;
    _codigoPago = snapshotData['codigoPago'] as String?;
    _cuentaRef = snapshotData['cuentaRef'] as DocumentReference?;
    _clienteRef = snapshotData['clienteRef'] as DocumentReference?;
    _metodoPago = snapshotData['metodoPago'] as String?;
    _referenciaSinpe = snapshotData['referenciaSinpe'] as String?;
    _fechaPago = snapshotData['fechaPago'] as DateTime?;
    _registradoPor = snapshotData['registradoPor'] as DocumentReference?;
    _estado = snapshotData['estado'] as String?;
    _observaciones = snapshotData['observaciones'] as String?;
    _fechaRegistro = snapshotData['fechaRegistro'] as DateTime?;
    _fechaActualizacion = snapshotData['fechaActualizacion'] as DateTime?;
    _fechaAnulacion = snapshotData['fechaAnulacion'] as DateTime?;
    _motivoAnulacion = snapshotData['motivoAnulacion'] as String?;
    _anuladoPor = snapshotData['anuladoPor'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('pagos');

  static Stream<PagosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PagosRecord.fromSnapshot(s));

  static Future<PagosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PagosRecord.fromSnapshot(s));

  static PagosRecord fromSnapshot(DocumentSnapshot snapshot) => PagosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PagosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PagosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PagosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PagosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createPagosRecordData({
  double? monto,
  String? metodo,
  DateTime? fecha,
  DocumentReference? cuenta,
  String? codigoPago,
  DocumentReference? cuentaRef,
  DocumentReference? clienteRef,
  String? metodoPago,
  String? referenciaSinpe,
  DateTime? fechaPago,
  DocumentReference? registradoPor,
  String? estado,
  String? observaciones,
  DateTime? fechaRegistro,
  DateTime? fechaActualizacion,
  DateTime? fechaAnulacion,
  String? motivoAnulacion,
  DocumentReference? anuladoPor,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'monto': monto,
      'metodo': metodo,
      'fecha': fecha,
      'cuenta': cuenta,
      'codigoPago': codigoPago,
      'cuentaRef': cuentaRef,
      'clienteRef': clienteRef,
      'metodoPago': metodoPago,
      'referenciaSinpe': referenciaSinpe,
      'fechaPago': fechaPago,
      'registradoPor': registradoPor,
      'estado': estado,
      'observaciones': observaciones,
      'fechaRegistro': fechaRegistro,
      'fechaActualizacion': fechaActualizacion,
      'fechaAnulacion': fechaAnulacion,
      'motivoAnulacion': motivoAnulacion,
      'anuladoPor': anuladoPor,
    }.withoutNulls,
  );

  return firestoreData;
}

class PagosRecordDocumentEquality implements Equality<PagosRecord> {
  const PagosRecordDocumentEquality();

  @override
  bool equals(PagosRecord? e1, PagosRecord? e2) {
    return e1?.monto == e2?.monto &&
        e1?.metodo == e2?.metodo &&
        e1?.fecha == e2?.fecha &&
        e1?.cuenta == e2?.cuenta &&
        e1?.codigoPago == e2?.codigoPago &&
        e1?.cuentaRef == e2?.cuentaRef &&
        e1?.clienteRef == e2?.clienteRef &&
        e1?.metodoPago == e2?.metodoPago &&
        e1?.referenciaSinpe == e2?.referenciaSinpe &&
        e1?.fechaPago == e2?.fechaPago &&
        e1?.registradoPor == e2?.registradoPor &&
        e1?.estado == e2?.estado &&
        e1?.observaciones == e2?.observaciones &&
        e1?.fechaRegistro == e2?.fechaRegistro &&
        e1?.fechaActualizacion == e2?.fechaActualizacion &&
        e1?.fechaAnulacion == e2?.fechaAnulacion &&
        e1?.motivoAnulacion == e2?.motivoAnulacion &&
        e1?.anuladoPor == e2?.anuladoPor;
  }

  @override
  int hash(PagosRecord? e) => const ListEquality().hash([
        e?.monto,
        e?.metodo,
        e?.fecha,
        e?.cuenta,
        e?.codigoPago,
        e?.cuentaRef,
        e?.clienteRef,
        e?.metodoPago,
        e?.referenciaSinpe,
        e?.fechaPago,
        e?.registradoPor,
        e?.estado,
        e?.observaciones,
        e?.fechaRegistro,
        e?.fechaActualizacion,
        e?.fechaAnulacion,
        e?.motivoAnulacion,
        e?.anuladoPor
      ]);

  @override
  bool isValidKey(Object? o) => o is PagosRecord;
}
