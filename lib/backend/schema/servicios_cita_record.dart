import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ServiciosCitaRecord extends FirestoreRecord {
  ServiciosCitaRecord._(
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

  // "duracionMinutos" field.
  int? _duracionMinutos;
  int get duracionMinutos => _duracionMinutos ?? 0;
  bool hasDuracionMinutos() => _duracionMinutos != null;

  // "orden" field.
  int? _orden;
  int get orden => _orden ?? 0;
  bool hasOrden() => _orden != null;

  // "categoriaServicio" field.
  String? _categoriaServicio;
  String get categoriaServicio => _categoriaServicio ?? '';
  bool hasCategoriaServicio() => _categoriaServicio != null;

  // "precioAplicado" field.
  int? _precioAplicado;
  int get precioAplicado => _precioAplicado ?? 0;
  bool hasPrecioAplicado() => _precioAplicado != null;

  // "observaciones" field.
  String? _observaciones;
  String get observaciones => _observaciones ?? '';
  bool hasObservaciones() => _observaciones != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _servicioRef = snapshotData['servicioRef'] as DocumentReference?;
    _nombreServicio = snapshotData['nombreServicio'] as String?;
    _duracionMinutos = castToType<int>(snapshotData['duracionMinutos']);
    _orden = castToType<int>(snapshotData['orden']);
    _categoriaServicio = snapshotData['categoriaServicio'] as String?;
    _precioAplicado = castToType<int>(snapshotData['precioAplicado']);
    _observaciones = snapshotData['observaciones'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('serviciosCita')
          : FirebaseFirestore.instance.collectionGroup('serviciosCita');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('serviciosCita').doc(id);

  static Stream<ServiciosCitaRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ServiciosCitaRecord.fromSnapshot(s));

  static Future<ServiciosCitaRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ServiciosCitaRecord.fromSnapshot(s));

  static ServiciosCitaRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ServiciosCitaRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ServiciosCitaRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ServiciosCitaRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ServiciosCitaRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ServiciosCitaRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createServiciosCitaRecordData({
  DocumentReference? servicioRef,
  String? nombreServicio,
  int? duracionMinutos,
  int? orden,
  String? categoriaServicio,
  int? precioAplicado,
  String? observaciones,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'servicioRef': servicioRef,
      'nombreServicio': nombreServicio,
      'duracionMinutos': duracionMinutos,
      'orden': orden,
      'categoriaServicio': categoriaServicio,
      'precioAplicado': precioAplicado,
      'observaciones': observaciones,
    }.withoutNulls,
  );

  return firestoreData;
}

class ServiciosCitaRecordDocumentEquality
    implements Equality<ServiciosCitaRecord> {
  const ServiciosCitaRecordDocumentEquality();

  @override
  bool equals(ServiciosCitaRecord? e1, ServiciosCitaRecord? e2) {
    return e1?.servicioRef == e2?.servicioRef &&
        e1?.nombreServicio == e2?.nombreServicio &&
        e1?.duracionMinutos == e2?.duracionMinutos &&
        e1?.orden == e2?.orden &&
        e1?.categoriaServicio == e2?.categoriaServicio &&
        e1?.precioAplicado == e2?.precioAplicado &&
        e1?.observaciones == e2?.observaciones;
  }

  @override
  int hash(ServiciosCitaRecord? e) => const ListEquality().hash([
        e?.servicioRef,
        e?.nombreServicio,
        e?.duracionMinutos,
        e?.orden,
        e?.categoriaServicio,
        e?.precioAplicado,
        e?.observaciones
      ]);

  @override
  bool isValidKey(Object? o) => o is ServiciosCitaRecord;
}
