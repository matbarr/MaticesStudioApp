import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProductosRecord extends FirestoreRecord {
  ProductosRecord._(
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

  // "unidadMedida" field.
  String? _unidadMedida;
  String get unidadMedida => _unidadMedida ?? '';
  bool hasUnidadMedida() => _unidadMedida != null;

  // "activo" field.
  bool? _activo;
  bool get activo => _activo ?? false;
  bool hasActivo() => _activo != null;

  // "codigoProducto" field.
  String? _codigoProducto;
  String get codigoProducto => _codigoProducto ?? '';
  bool hasCodigoProducto() => _codigoProducto != null;

  // "nombreNormalizado" field.
  String? _nombreNormalizado;
  String get nombreNormalizado => _nombreNormalizado ?? '';
  bool hasNombreNormalizado() => _nombreNormalizado != null;

  // "categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  bool hasCategoria() => _categoria != null;

  // "imagen" field.
  String? _imagen;
  String get imagen => _imagen ?? '';
  bool hasImagen() => _imagen != null;

  // "fechaCreacion" field.
  DateTime? _fechaCreacion;
  DateTime? get fechaCreacion => _fechaCreacion;
  bool hasFechaCreacion() => _fechaCreacion != null;

  // "creadoPor" field.
  DocumentReference? _creadoPor;
  DocumentReference? get creadoPor => _creadoPor;
  bool hasCreadoPor() => _creadoPor != null;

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

  // "cantidadActual" field.
  double? _cantidadActual;
  double get cantidadActual => _cantidadActual ?? 0.0;
  bool hasCantidadActual() => _cantidadActual != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _descripcion = snapshotData['descripcion'] as String?;
    _unidadMedida = snapshotData['unidadMedida'] as String?;
    _activo = snapshotData['activo'] as bool?;
    _codigoProducto = snapshotData['codigoProducto'] as String?;
    _nombreNormalizado = snapshotData['nombreNormalizado'] as String?;
    _categoria = snapshotData['categoria'] as String?;
    _imagen = snapshotData['imagen'] as String?;
    _fechaCreacion = snapshotData['fechaCreacion'] as DateTime?;
    _creadoPor = snapshotData['creadoPor'] as DocumentReference?;
    _fechaActualizacion = snapshotData['fechaActualizacion'] as DateTime?;
    _fechaDesactivacion = snapshotData['fechaDesactivacion'] as DateTime?;
    _motivoDesactivacion = snapshotData['motivoDesactivacion'] as String?;
    _cantidadActual = castToType<double>(snapshotData['cantidadActual']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('productos');

  static Stream<ProductosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProductosRecord.fromSnapshot(s));

  static Future<ProductosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProductosRecord.fromSnapshot(s));

  static ProductosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProductosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProductosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProductosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProductosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProductosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createProductosRecordData({
  String? nombre,
  String? descripcion,
  String? unidadMedida,
  bool? activo,
  String? codigoProducto,
  String? nombreNormalizado,
  String? categoria,
  String? imagen,
  DateTime? fechaCreacion,
  DocumentReference? creadoPor,
  DateTime? fechaActualizacion,
  DateTime? fechaDesactivacion,
  String? motivoDesactivacion,
  double? cantidadActual,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'descripcion': descripcion,
      'unidadMedida': unidadMedida,
      'activo': activo,
      'codigoProducto': codigoProducto,
      'nombreNormalizado': nombreNormalizado,
      'categoria': categoria,
      'imagen': imagen,
      'fechaCreacion': fechaCreacion,
      'creadoPor': creadoPor,
      'fechaActualizacion': fechaActualizacion,
      'fechaDesactivacion': fechaDesactivacion,
      'motivoDesactivacion': motivoDesactivacion,
      'cantidadActual': cantidadActual,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProductosRecordDocumentEquality implements Equality<ProductosRecord> {
  const ProductosRecordDocumentEquality();

  @override
  bool equals(ProductosRecord? e1, ProductosRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.descripcion == e2?.descripcion &&
        e1?.unidadMedida == e2?.unidadMedida &&
        e1?.activo == e2?.activo &&
        e1?.codigoProducto == e2?.codigoProducto &&
        e1?.nombreNormalizado == e2?.nombreNormalizado &&
        e1?.categoria == e2?.categoria &&
        e1?.imagen == e2?.imagen &&
        e1?.fechaCreacion == e2?.fechaCreacion &&
        e1?.creadoPor == e2?.creadoPor &&
        e1?.fechaActualizacion == e2?.fechaActualizacion &&
        e1?.fechaDesactivacion == e2?.fechaDesactivacion &&
        e1?.motivoDesactivacion == e2?.motivoDesactivacion &&
        e1?.cantidadActual == e2?.cantidadActual;
  }

  @override
  int hash(ProductosRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.descripcion,
        e?.unidadMedida,
        e?.activo,
        e?.codigoProducto,
        e?.nombreNormalizado,
        e?.categoria,
        e?.imagen,
        e?.fechaCreacion,
        e?.creadoPor,
        e?.fechaActualizacion,
        e?.fechaDesactivacion,
        e?.motivoDesactivacion,
        e?.cantidadActual
      ]);

  @override
  bool isValidKey(Object? o) => o is ProductosRecord;
}
