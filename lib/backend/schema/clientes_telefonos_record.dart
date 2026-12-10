import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ClientesTelefonosRecord extends FirestoreRecord {
  ClientesTelefonosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "clienteRef" field.
  DocumentReference? _clienteRef;
  DocumentReference? get clienteRef => _clienteRef;
  bool hasClienteRef() => _clienteRef != null;

  // "fechaCreacion" field.
  DateTime? _fechaCreacion;
  DateTime? get fechaCreacion => _fechaCreacion;
  bool hasFechaCreacion() => _fechaCreacion != null;

  void _initializeFields() {
    _clienteRef = snapshotData['clienteRef'] as DocumentReference?;
    _fechaCreacion = snapshotData['fechaCreacion'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('clientes_telefonos');

  static Stream<ClientesTelefonosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ClientesTelefonosRecord.fromSnapshot(s));

  static Future<ClientesTelefonosRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => ClientesTelefonosRecord.fromSnapshot(s));

  static ClientesTelefonosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ClientesTelefonosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ClientesTelefonosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ClientesTelefonosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ClientesTelefonosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ClientesTelefonosRecord &&
      reference.path == other.reference.path;
}

Map<String, dynamic> createClientesTelefonosRecordData({
  DocumentReference? clienteRef,
  DateTime? fechaCreacion,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'clienteRef': clienteRef,
      'fechaCreacion': fechaCreacion,
    }.withoutNulls,
  );

  return firestoreData;
}

class ClientesTelefonosRecordDocumentEquality
    implements Equality<ClientesTelefonosRecord> {
  const ClientesTelefonosRecordDocumentEquality();

  @override
  bool equals(ClientesTelefonosRecord? e1, ClientesTelefonosRecord? e2) {
    return e1?.clienteRef == e2?.clienteRef &&
        e1?.fechaCreacion == e2?.fechaCreacion;
  }

  @override
  int hash(ClientesTelefonosRecord? e) =>
      const ListEquality().hash([e?.clienteRef, e?.fechaCreacion]);

  @override
  bool isValidKey(Object? o) => o is ClientesTelefonosRecord;
}
