import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DetallesRecord extends FirestoreRecord {
  DetallesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "servicioRef" field.
  DocumentReference? _servicioRef;
  DocumentReference? get servicioRef => _servicioRef;
  bool hasServicioRef() => _servicioRef != null;

  // "nombreServicio" field.
  String? _nombreServicio;
  String get nombreServicio => _nombreServicio ?? '';
  bool hasNombreServicio() => _nombreServicio != null;

  // "categoriaServicio" field.
  String? _categoriaServicio;
  String get categoriaServicio => _categoriaServicio ?? '';
  bool hasCategoriaServicio() => _categoriaServicio != null;

  // "cantidad" field.
  int? _cantidad;
  int get cantidad => _cantidad ?? 0;
  bool hasCantidad() => _cantidad != null;

  // "precioUnitario" field.
  int? _precioUnitario;
  int get precioUnitario => _precioUnitario ?? 0;
  bool hasPrecioUnitario() => _precioUnitario != null;

  // "subtotalLinea" field.
  int? _subtotalLinea;
  int get subtotalLinea => _subtotalLinea ?? 0;
  bool hasSubtotalLinea() => _subtotalLinea != null;

  // "tasaIVA" field.
  double? _tasaIVA;
  double get tasaIVA => _tasaIVA ?? 0.0;
  bool hasTasaIVA() => _tasaIVA != null;

  // "montoIVA" field.
  int? _montoIVA;
  int get montoIVA => _montoIVA ?? 0;
  bool hasMontoIVA() => _montoIVA != null;

  // "totalLinea" field.
  int? _totalLinea;
  int get totalLinea => _totalLinea ?? 0;
  bool hasTotalLinea() => _totalLinea != null;

  // "orden" field.
  int? _orden;
  int get orden => _orden ?? 0;
  bool hasOrden() => _orden != null;

  // "observaciones" field.
  String? _observaciones;
  String get observaciones => _observaciones ?? '';
  bool hasObservaciones() => _observaciones != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _servicioRef = snapshotData['servicioRef'] as DocumentReference?;
    _nombreServicio = snapshotData['nombreServicio'] as String?;
    _categoriaServicio = snapshotData['categoriaServicio'] as String?;
    _cantidad = castToType<int>(snapshotData['cantidad']);
    _precioUnitario = castToType<int>(snapshotData['precioUnitario']);
    _subtotalLinea = castToType<int>(snapshotData['subtotalLinea']);
    _tasaIVA = castToType<double>(snapshotData['tasaIVA']);
    _montoIVA = castToType<int>(snapshotData['montoIVA']);
    _totalLinea = castToType<int>(snapshotData['totalLinea']);
    _orden = castToType<int>(snapshotData['orden']);
    _observaciones = snapshotData['observaciones'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('detalles')
          : FirebaseFirestore.instance.collectionGroup('detalles');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('detalles').doc(id);

  static Stream<DetallesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DetallesRecord.fromSnapshot(s));

  static Future<DetallesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DetallesRecord.fromSnapshot(s));

  static DetallesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DetallesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DetallesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DetallesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DetallesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DetallesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createDetallesRecordData({
  DocumentReference? servicioRef,
  String? nombreServicio,
  String? categoriaServicio,
  int? cantidad,
  int? precioUnitario,
  int? subtotalLinea,
  double? tasaIVA,
  int? montoIVA,
  int? totalLinea,
  int? orden,
  String? observaciones,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'servicioRef': servicioRef,
      'nombreServicio': nombreServicio,
      'categoriaServicio': categoriaServicio,
      'cantidad': cantidad,
      'precioUnitario': precioUnitario,
      'subtotalLinea': subtotalLinea,
      'tasaIVA': tasaIVA,
      'montoIVA': montoIVA,
      'totalLinea': totalLinea,
      'orden': orden,
      'observaciones': observaciones,
    }.withoutNulls,
  );

  return firestoreData;
}

class DetallesRecordDocumentEquality implements Equality<DetallesRecord> {
  const DetallesRecordDocumentEquality();

  @override
  bool equals(DetallesRecord? e1, DetallesRecord? e2) {
    return e1?.servicioRef == e2?.servicioRef &&
        e1?.nombreServicio == e2?.nombreServicio &&
        e1?.categoriaServicio == e2?.categoriaServicio &&
        e1?.cantidad == e2?.cantidad &&
        e1?.precioUnitario == e2?.precioUnitario &&
        e1?.subtotalLinea == e2?.subtotalLinea &&
        e1?.tasaIVA == e2?.tasaIVA &&
        e1?.montoIVA == e2?.montoIVA &&
        e1?.totalLinea == e2?.totalLinea &&
        e1?.orden == e2?.orden &&
        e1?.observaciones == e2?.observaciones;
  }

  @override
  int hash(DetallesRecord? e) => const ListEquality().hash([
        e?.servicioRef,
        e?.nombreServicio,
        e?.categoriaServicio,
        e?.cantidad,
        e?.precioUnitario,
        e?.subtotalLinea,
        e?.tasaIVA,
        e?.montoIVA,
        e?.totalLinea,
        e?.orden,
        e?.observaciones
      ]);

  @override
  bool isValidKey(Object? o) => o is DetallesRecord;
}
