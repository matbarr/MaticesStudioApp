import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AccesosClienteRecord extends FirestoreRecord {
  AccesosClienteRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "tokenHash" field.
  String? _tokenHash;
  String get tokenHash => _tokenHash ?? '';
  bool hasTokenHash() => _tokenHash != null;

  // "fechaCreacion" field.
  DateTime? _fechaCreacion;
  DateTime? get fechaCreacion => _fechaCreacion;
  bool hasFechaCreacion() => _fechaCreacion != null;

  // "fechaExpiracion" field.
  DateTime? _fechaExpiracion;
  DateTime? get fechaExpiracion => _fechaExpiracion;
  bool hasFechaExpiracion() => _fechaExpiracion != null;

  // "activo" field.
  bool? _activo;
  bool get activo => _activo ?? false;
  bool hasActivo() => _activo != null;

  // "ultimoUso" field.
  DateTime? _ultimoUso;
  DateTime? get ultimoUso => _ultimoUso;
  bool hasUltimoUso() => _ultimoUso != null;

  // "fechaRevocacion" field.
  DateTime? _fechaRevocacion;
  DateTime? get fechaRevocacion => _fechaRevocacion;
  bool hasFechaRevocacion() => _fechaRevocacion != null;

  // "motivoRevocacion" field.
  String? _motivoRevocacion;
  String get motivoRevocacion => _motivoRevocacion ?? '';
  bool hasMotivoRevocacion() => _motivoRevocacion != null;

  // "versionCita" field.
  int? _versionCita;
  int get versionCita => _versionCita ?? 0;
  bool hasVersionCita() => _versionCita != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _tokenHash = snapshotData['tokenHash'] as String?;
    _fechaCreacion = snapshotData['fechaCreacion'] as DateTime?;
    _fechaExpiracion = snapshotData['fechaExpiracion'] as DateTime?;
    _activo = snapshotData['activo'] as bool?;
    _ultimoUso = snapshotData['ultimoUso'] as DateTime?;
    _fechaRevocacion = snapshotData['fechaRevocacion'] as DateTime?;
    _motivoRevocacion = snapshotData['motivoRevocacion'] as String?;
    _versionCita = castToType<int>(snapshotData['versionCita']);
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('accesosCliente')
          : FirebaseFirestore.instance.collectionGroup('accesosCliente');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('accesosCliente').doc(id);

  static Stream<AccesosClienteRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AccesosClienteRecord.fromSnapshot(s));

  static Future<AccesosClienteRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AccesosClienteRecord.fromSnapshot(s));

  static AccesosClienteRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AccesosClienteRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AccesosClienteRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AccesosClienteRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AccesosClienteRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AccesosClienteRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createAccesosClienteRecordData({
  String? tokenHash,
  DateTime? fechaCreacion,
  DateTime? fechaExpiracion,
  bool? activo,
  DateTime? ultimoUso,
  DateTime? fechaRevocacion,
  String? motivoRevocacion,
  int? versionCita,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'tokenHash': tokenHash,
      'fechaCreacion': fechaCreacion,
      'fechaExpiracion': fechaExpiracion,
      'activo': activo,
      'ultimoUso': ultimoUso,
      'fechaRevocacion': fechaRevocacion,
      'motivoRevocacion': motivoRevocacion,
      'versionCita': versionCita,
    }.withoutNulls,
  );

  return firestoreData;
}

class AccesosClienteRecordDocumentEquality
    implements Equality<AccesosClienteRecord> {
  const AccesosClienteRecordDocumentEquality();

  @override
  bool equals(AccesosClienteRecord? e1, AccesosClienteRecord? e2) {
    return e1?.tokenHash == e2?.tokenHash &&
        e1?.fechaCreacion == e2?.fechaCreacion &&
        e1?.fechaExpiracion == e2?.fechaExpiracion &&
        e1?.activo == e2?.activo &&
        e1?.ultimoUso == e2?.ultimoUso &&
        e1?.fechaRevocacion == e2?.fechaRevocacion &&
        e1?.motivoRevocacion == e2?.motivoRevocacion &&
        e1?.versionCita == e2?.versionCita;
  }

  @override
  int hash(AccesosClienteRecord? e) => const ListEquality().hash([
        e?.tokenHash,
        e?.fechaCreacion,
        e?.fechaExpiracion,
        e?.activo,
        e?.ultimoUso,
        e?.fechaRevocacion,
        e?.motivoRevocacion,
        e?.versionCita
      ]);

  @override
  bool isValidKey(Object? o) => o is AccesosClienteRecord;
}
