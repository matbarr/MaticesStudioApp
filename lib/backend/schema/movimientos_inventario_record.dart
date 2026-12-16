import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MovimientosInventarioRecord extends FirestoreRecord {
  MovimientosInventarioRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "codigoMovimiento" field.
  String? _codigoMovimiento;
  String get codigoMovimiento => _codigoMovimiento ?? '';
  bool hasCodigoMovimiento() => _codigoMovimiento != null;

  // "productoRef" field.
  DocumentReference? _productoRef;
  DocumentReference? get productoRef => _productoRef;
  bool hasProductoRef() => _productoRef != null;

  // "codigoProducto" field.
  String? _codigoProducto;
  String get codigoProducto => _codigoProducto ?? '';
  bool hasCodigoProducto() => _codigoProducto != null;

  // "nombreProducto" field.
  String? _nombreProducto;
  String get nombreProducto => _nombreProducto ?? '';
  bool hasNombreProducto() => _nombreProducto != null;

  // "categoriaProducto" field.
  String? _categoriaProducto;
  String get categoriaProducto => _categoriaProducto ?? '';
  bool hasCategoriaProducto() => _categoriaProducto != null;

  // "unidadMedida" field.
  String? _unidadMedida;
  String get unidadMedida => _unidadMedida ?? '';
  bool hasUnidadMedida() => _unidadMedida != null;

  // "tipoMovimiento" field.
  String? _tipoMovimiento;
  String get tipoMovimiento => _tipoMovimiento ?? '';
  bool hasTipoMovimiento() => _tipoMovimiento != null;

  // "direccionMovimiento" field.
  String? _direccionMovimiento;
  String get direccionMovimiento => _direccionMovimiento ?? '';
  bool hasDireccionMovimiento() => _direccionMovimiento != null;

  // "cantidad" field.
  double? _cantidad;
  double get cantidad => _cantidad ?? 0.0;
  bool hasCantidad() => _cantidad != null;

  // "cantidadAnterior" field.
  double? _cantidadAnterior;
  double get cantidadAnterior => _cantidadAnterior ?? 0.0;
  bool hasCantidadAnterior() => _cantidadAnterior != null;

  // "cantidadPosterior" field.
  double? _cantidadPosterior;
  double get cantidadPosterior => _cantidadPosterior ?? 0.0;
  bool hasCantidadPosterior() => _cantidadPosterior != null;

  // "motivo" field.
  String? _motivo;
  String get motivo => _motivo ?? '';
  bool hasMotivo() => _motivo != null;

  // "observaciones" field.
  String? _observaciones;
  String get observaciones => _observaciones ?? '';
  bool hasObservaciones() => _observaciones != null;

  // "fechaMovimiento" field.
  DateTime? _fechaMovimiento;
  DateTime? get fechaMovimiento => _fechaMovimiento;
  bool hasFechaMovimiento() => _fechaMovimiento != null;

  // "registradoPor" field.
  DocumentReference? _registradoPor;
  DocumentReference? get registradoPor => _registradoPor;
  bool hasRegistradoPor() => _registradoPor != null;

  // "fechaRegistro" field.
  DateTime? _fechaRegistro;
  DateTime? get fechaRegistro => _fechaRegistro;
  bool hasFechaRegistro() => _fechaRegistro != null;

  // "movimientoOrigenRef" field.
  DocumentReference? _movimientoOrigenRef;
  DocumentReference? get movimientoOrigenRef => _movimientoOrigenRef;
  bool hasMovimientoOrigenRef() => _movimientoOrigenRef != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "usuarioRef" field.
  DocumentReference? _usuarioRef;
  DocumentReference? get usuarioRef => _usuarioRef;
  bool hasUsuarioRef() => _usuarioRef != null;

  // "usuarioNombre" field.
  String? _usuarioNombre;
  String get usuarioNombre => _usuarioNombre ?? '';
  bool hasUsuarioNombre() => _usuarioNombre != null;

  void _initializeFields() {
    _codigoMovimiento = snapshotData['codigoMovimiento'] as String?;
    _productoRef = snapshotData['productoRef'] as DocumentReference?;
    _codigoProducto = snapshotData['codigoProducto'] as String?;
    _nombreProducto = snapshotData['nombreProducto'] as String?;
    _categoriaProducto = snapshotData['categoriaProducto'] as String?;
    _unidadMedida = snapshotData['unidadMedida'] as String?;
    _tipoMovimiento = snapshotData['tipoMovimiento'] as String?;
    _direccionMovimiento = snapshotData['direccionMovimiento'] as String?;
    _cantidad = castToType<double>(snapshotData['cantidad']);
    _cantidadAnterior = castToType<double>(snapshotData['cantidadAnterior']);
    _cantidadPosterior = castToType<double>(snapshotData['cantidadPosterior']);
    _motivo = snapshotData['motivo'] as String?;
    _observaciones = snapshotData['observaciones'] as String?;
    _fechaMovimiento = snapshotData['fechaMovimiento'] as DateTime?;
    _registradoPor = snapshotData['registradoPor'] as DocumentReference?;
    _fechaRegistro = snapshotData['fechaRegistro'] as DateTime?;
    _movimientoOrigenRef =
        snapshotData['movimientoOrigenRef'] as DocumentReference?;
    _fecha = snapshotData['fecha'] as DateTime?;
    _usuarioRef = snapshotData['usuarioRef'] as DocumentReference?;
    _usuarioNombre = snapshotData['usuarioNombre'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('movimientosInventario');

  static Stream<MovimientosInventarioRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => MovimientosInventarioRecord.fromSnapshot(s));

  static Future<MovimientosInventarioRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => MovimientosInventarioRecord.fromSnapshot(s));

  static MovimientosInventarioRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MovimientosInventarioRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MovimientosInventarioRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MovimientosInventarioRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MovimientosInventarioRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MovimientosInventarioRecord &&
      reference.path == other.reference.path;
}

Map<String, dynamic> createMovimientosInventarioRecordData({
  String? codigoMovimiento,
  DocumentReference? productoRef,
  String? codigoProducto,
  String? nombreProducto,
  String? categoriaProducto,
  String? unidadMedida,
  String? tipoMovimiento,
  String? direccionMovimiento,
  double? cantidad,
  double? cantidadAnterior,
  double? cantidadPosterior,
  String? motivo,
  String? observaciones,
  DateTime? fechaMovimiento,
  DocumentReference? registradoPor,
  DateTime? fechaRegistro,
  DocumentReference? movimientoOrigenRef,
  DateTime? fecha,
  DocumentReference? usuarioRef,
  String? usuarioNombre,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'codigoMovimiento': codigoMovimiento,
      'productoRef': productoRef,
      'codigoProducto': codigoProducto,
      'nombreProducto': nombreProducto,
      'categoriaProducto': categoriaProducto,
      'unidadMedida': unidadMedida,
      'tipoMovimiento': tipoMovimiento,
      'direccionMovimiento': direccionMovimiento,
      'cantidad': cantidad,
      'cantidadAnterior': cantidadAnterior,
      'cantidadPosterior': cantidadPosterior,
      'motivo': motivo,
      'observaciones': observaciones,
      'fechaMovimiento': fechaMovimiento,
      'registradoPor': registradoPor,
      'fechaRegistro': fechaRegistro,
      'movimientoOrigenRef': movimientoOrigenRef,
      'fecha': fecha,
      'usuarioRef': usuarioRef,
      'usuarioNombre': usuarioNombre,
    }.withoutNulls,
  );

  return firestoreData;
}

class MovimientosInventarioRecordDocumentEquality
    implements Equality<MovimientosInventarioRecord> {
  const MovimientosInventarioRecordDocumentEquality();

  @override
  bool equals(
      MovimientosInventarioRecord? e1, MovimientosInventarioRecord? e2) {
    return e1?.codigoMovimiento == e2?.codigoMovimiento &&
        e1?.productoRef == e2?.productoRef &&
        e1?.codigoProducto == e2?.codigoProducto &&
        e1?.nombreProducto == e2?.nombreProducto &&
        e1?.categoriaProducto == e2?.categoriaProducto &&
        e1?.unidadMedida == e2?.unidadMedida &&
        e1?.tipoMovimiento == e2?.tipoMovimiento &&
        e1?.direccionMovimiento == e2?.direccionMovimiento &&
        e1?.cantidad == e2?.cantidad &&
        e1?.cantidadAnterior == e2?.cantidadAnterior &&
        e1?.cantidadPosterior == e2?.cantidadPosterior &&
        e1?.motivo == e2?.motivo &&
        e1?.observaciones == e2?.observaciones &&
        e1?.fechaMovimiento == e2?.fechaMovimiento &&
        e1?.registradoPor == e2?.registradoPor &&
        e1?.fechaRegistro == e2?.fechaRegistro &&
        e1?.movimientoOrigenRef == e2?.movimientoOrigenRef &&
        e1?.fecha == e2?.fecha &&
        e1?.usuarioRef == e2?.usuarioRef &&
        e1?.usuarioNombre == e2?.usuarioNombre;
  }

  @override
  int hash(MovimientosInventarioRecord? e) => const ListEquality().hash([
        e?.codigoMovimiento,
        e?.productoRef,
        e?.codigoProducto,
        e?.nombreProducto,
        e?.categoriaProducto,
        e?.unidadMedida,
        e?.tipoMovimiento,
        e?.direccionMovimiento,
        e?.cantidad,
        e?.cantidadAnterior,
        e?.cantidadPosterior,
        e?.motivo,
        e?.observaciones,
        e?.fechaMovimiento,
        e?.registradoPor,
        e?.fechaRegistro,
        e?.movimientoOrigenRef,
        e?.fecha,
        e?.usuarioRef,
        e?.usuarioNombre
      ]);

  @override
  bool isValidKey(Object? o) => o is MovimientosInventarioRecord;
}
