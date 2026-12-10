import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CuentasRecord extends FirestoreRecord {
  CuentasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "clienta" field.
  String? _clienta;
  String get clienta => _clienta ?? '';
  bool hasClienta() => _clienta != null;

  // "servicio" field.
  String? _servicio;
  String get servicio => _servicio ?? '';
  bool hasServicio() => _servicio != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "subtotal" field.
  double? _subtotal;
  double get subtotal => _subtotal ?? 0.0;
  bool hasSubtotal() => _subtotal != null;

  // "iva" field.
  double? _iva;
  double get iva => _iva ?? 0.0;
  bool hasIva() => _iva != null;

  // "total" field.
  double? _total;
  double get total => _total ?? 0.0;
  bool hasTotal() => _total != null;

  // "pagado" field.
  double? _pagado;
  double get pagado => _pagado ?? 0.0;
  bool hasPagado() => _pagado != null;

  // "saldo" field.
  double? _saldo;
  double get saldo => _saldo ?? 0.0;
  bool hasSaldo() => _saldo != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "cita" field.
  DocumentReference? _cita;
  DocumentReference? get cita => _cita;
  bool hasCita() => _cita != null;

  // "codigoCuenta" field.
  String? _codigoCuenta;
  String get codigoCuenta => _codigoCuenta ?? '';
  bool hasCodigoCuenta() => _codigoCuenta != null;

  // "citaRef" field.
  DocumentReference? _citaRef;
  DocumentReference? get citaRef => _citaRef;
  bool hasCitaRef() => _citaRef != null;

  // "clienteRef" field.
  DocumentReference? _clienteRef;
  DocumentReference? get clienteRef => _clienteRef;
  bool hasClienteRef() => _clienteRef != null;

  // "tasaIVA" field.
  double? _tasaIVA;
  double get tasaIVA => _tasaIVA ?? 0.0;
  bool hasTasaIVA() => _tasaIVA != null;

  // "montoIVA" field.
  int? _montoIVA;
  int get montoIVA => _montoIVA ?? 0;
  bool hasMontoIVA() => _montoIVA != null;

  // "metodoIVA" field.
  String? _metodoIVA;
  String get metodoIVA => _metodoIVA ?? '';
  bool hasMetodoIVA() => _metodoIVA != null;

  // "totalPagado" field.
  int? _totalPagado;
  int get totalPagado => _totalPagado ?? 0;
  bool hasTotalPagado() => _totalPagado != null;

  // "saldoPendiente" field.
  int? _saldoPendiente;
  int get saldoPendiente => _saldoPendiente ?? 0;
  bool hasSaldoPendiente() => _saldoPendiente != null;

  // "cantidadDetalles" field.
  int? _cantidadDetalles;
  int get cantidadDetalles => _cantidadDetalles ?? 0;
  bool hasCantidadDetalles() => _cantidadDetalles != null;

  // "observaciones" field.
  String? _observaciones;
  String get observaciones => _observaciones ?? '';
  bool hasObservaciones() => _observaciones != null;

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

  // "fechaAnulacion" field.
  DateTime? _fechaAnulacion;
  DateTime? get fechaAnulacion => _fechaAnulacion;
  bool hasFechaAnulacion() => _fechaAnulacion != null;

  // "motivoAnulacion" field.
  String? _motivoAnulacion;
  String get motivoAnulacion => _motivoAnulacion ?? '';
  bool hasMotivoAnulacion() => _motivoAnulacion != null;

  // "anuladaPor" field.
  DocumentReference? _anuladaPor;
  DocumentReference? get anuladaPor => _anuladaPor;
  bool hasAnuladaPor() => _anuladaPor != null;

  void _initializeFields() {
    _clienta = snapshotData['clienta'] as String?;
    _servicio = snapshotData['servicio'] as String?;
    _fecha = snapshotData['fecha'] as DateTime?;
    _subtotal = castToType<double>(snapshotData['subtotal']);
    _iva = castToType<double>(snapshotData['iva']);
    _total = castToType<double>(snapshotData['total']);
    _pagado = castToType<double>(snapshotData['pagado']);
    _saldo = castToType<double>(snapshotData['saldo']);
    _estado = snapshotData['estado'] as String?;
    _cita = snapshotData['cita'] as DocumentReference?;
    _codigoCuenta = snapshotData['codigoCuenta'] as String?;
    _citaRef = snapshotData['citaRef'] as DocumentReference?;
    _clienteRef = snapshotData['clienteRef'] as DocumentReference?;
    _tasaIVA = castToType<double>(snapshotData['tasaIVA']);
    _montoIVA = castToType<int>(snapshotData['montoIVA']);
    _metodoIVA = snapshotData['metodoIVA'] as String?;
    _totalPagado = castToType<int>(snapshotData['totalPagado']);
    _saldoPendiente = castToType<int>(snapshotData['saldoPendiente']);
    _cantidadDetalles = castToType<int>(snapshotData['cantidadDetalles']);
    _observaciones = snapshotData['observaciones'] as String?;
    _creadoPor = snapshotData['creadoPor'] as DocumentReference?;
    _fechaCreacion = snapshotData['fechaCreacion'] as DateTime?;
    _fechaActualizacion = snapshotData['fechaActualizacion'] as DateTime?;
    _fechaAnulacion = snapshotData['fechaAnulacion'] as DateTime?;
    _motivoAnulacion = snapshotData['motivoAnulacion'] as String?;
    _anuladaPor = snapshotData['anuladaPor'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('cuentas');

  static Stream<CuentasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CuentasRecord.fromSnapshot(s));

  static Future<CuentasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CuentasRecord.fromSnapshot(s));

  static CuentasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CuentasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CuentasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CuentasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CuentasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CuentasRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createCuentasRecordData({
  String? clienta,
  String? servicio,
  DateTime? fecha,
  double? subtotal,
  double? iva,
  double? total,
  double? pagado,
  double? saldo,
  String? estado,
  DocumentReference? cita,
  String? codigoCuenta,
  DocumentReference? citaRef,
  DocumentReference? clienteRef,
  double? tasaIVA,
  int? montoIVA,
  String? metodoIVA,
  int? totalPagado,
  int? saldoPendiente,
  int? cantidadDetalles,
  String? observaciones,
  DocumentReference? creadoPor,
  DateTime? fechaCreacion,
  DateTime? fechaActualizacion,
  DateTime? fechaAnulacion,
  String? motivoAnulacion,
  DocumentReference? anuladaPor,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'clienta': clienta,
      'servicio': servicio,
      'fecha': fecha,
      'subtotal': subtotal,
      'iva': iva,
      'total': total,
      'pagado': pagado,
      'saldo': saldo,
      'estado': estado,
      'cita': cita,
      'codigoCuenta': codigoCuenta,
      'citaRef': citaRef,
      'clienteRef': clienteRef,
      'tasaIVA': tasaIVA,
      'montoIVA': montoIVA,
      'metodoIVA': metodoIVA,
      'totalPagado': totalPagado,
      'saldoPendiente': saldoPendiente,
      'cantidadDetalles': cantidadDetalles,
      'observaciones': observaciones,
      'creadoPor': creadoPor,
      'fechaCreacion': fechaCreacion,
      'fechaActualizacion': fechaActualizacion,
      'fechaAnulacion': fechaAnulacion,
      'motivoAnulacion': motivoAnulacion,
      'anuladaPor': anuladaPor,
    }.withoutNulls,
  );

  return firestoreData;
}

class CuentasRecordDocumentEquality implements Equality<CuentasRecord> {
  const CuentasRecordDocumentEquality();

  @override
  bool equals(CuentasRecord? e1, CuentasRecord? e2) {
    return e1?.clienta == e2?.clienta &&
        e1?.servicio == e2?.servicio &&
        e1?.fecha == e2?.fecha &&
        e1?.subtotal == e2?.subtotal &&
        e1?.iva == e2?.iva &&
        e1?.total == e2?.total &&
        e1?.pagado == e2?.pagado &&
        e1?.saldo == e2?.saldo &&
        e1?.estado == e2?.estado &&
        e1?.cita == e2?.cita &&
        e1?.codigoCuenta == e2?.codigoCuenta &&
        e1?.citaRef == e2?.citaRef &&
        e1?.clienteRef == e2?.clienteRef &&
        e1?.tasaIVA == e2?.tasaIVA &&
        e1?.montoIVA == e2?.montoIVA &&
        e1?.metodoIVA == e2?.metodoIVA &&
        e1?.totalPagado == e2?.totalPagado &&
        e1?.saldoPendiente == e2?.saldoPendiente &&
        e1?.cantidadDetalles == e2?.cantidadDetalles &&
        e1?.observaciones == e2?.observaciones &&
        e1?.creadoPor == e2?.creadoPor &&
        e1?.fechaCreacion == e2?.fechaCreacion &&
        e1?.fechaActualizacion == e2?.fechaActualizacion &&
        e1?.fechaAnulacion == e2?.fechaAnulacion &&
        e1?.motivoAnulacion == e2?.motivoAnulacion &&
        e1?.anuladaPor == e2?.anuladaPor;
  }

  @override
  int hash(CuentasRecord? e) => const ListEquality().hash([
        e?.clienta,
        e?.servicio,
        e?.fecha,
        e?.subtotal,
        e?.iva,
        e?.total,
        e?.pagado,
        e?.saldo,
        e?.estado,
        e?.cita,
        e?.codigoCuenta,
        e?.citaRef,
        e?.clienteRef,
        e?.tasaIVA,
        e?.montoIVA,
        e?.metodoIVA,
        e?.totalPagado,
        e?.saldoPendiente,
        e?.cantidadDetalles,
        e?.observaciones,
        e?.creadoPor,
        e?.fechaCreacion,
        e?.fechaActualizacion,
        e?.fechaAnulacion,
        e?.motivoAnulacion,
        e?.anuladaPor
      ]);

  @override
  bool isValidKey(Object? o) => o is CuentasRecord;
}
