import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ClientasRecord extends FirestoreRecord {
  ClientasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "telefono" field.
  String? _telefono;
  String get telefono => _telefono ?? '';
  bool hasTelefono() => _telefono != null;

  // "activo" field.
  bool? _activo;
  bool get activo => _activo ?? false;
  bool hasActivo() => _activo != null;

  // "apellidos" field.
  String? _apellidos;
  String get apellidos => _apellidos ?? '';
  bool hasApellidos() => _apellidos != null;

  // "correo" field.
  String? _correo;
  String get correo => _correo ?? '';
  bool hasCorreo() => _correo != null;

  // "observaciones" field.
  String? _observaciones;
  String get observaciones => _observaciones ?? '';
  bool hasObservaciones() => _observaciones != null;

  // "fechaDesactivacion" field.
  DateTime? _fechaDesactivacion;
  DateTime? get fechaDesactivacion => _fechaDesactivacion;
  bool hasFechaDesactivacion() => _fechaDesactivacion != null;

  // "fechaRegistro" field.
  DateTime? _fechaRegistro;
  DateTime? get fechaRegistro => _fechaRegistro;
  bool hasFechaRegistro() => _fechaRegistro != null;

  // "fechaActualizacion" field.
  DateTime? _fechaActualizacion;
  DateTime? get fechaActualizacion => _fechaActualizacion;
  bool hasFechaActualizacion() => _fechaActualizacion != null;

  // "registradoPor" field.
  DocumentReference? _registradoPor;
  DocumentReference? get registradoPor => _registradoPor;
  bool hasRegistradoPor() => _registradoPor != null;

  // "motivoDesactivacion" field.
  String? _motivoDesactivacion;
  String get motivoDesactivacion => _motivoDesactivacion ?? '';
  bool hasMotivoDesactivacion() => _motivoDesactivacion != null;

  // "codigoPais" field.
  String? _codigoPais;
  String get codigoPais => _codigoPais ?? '';
  bool hasCodigoPais() => _codigoPais != null;

  // "telefonoNormalizado" field.
  String? _telefonoNormalizado;
  String get telefonoNormalizado => _telefonoNormalizado ?? '';
  bool hasTelefonoNormalizado() => _telefonoNormalizado != null;

  // "origenRegistro" field.
  String? _origenRegistro;
  String get origenRegistro => _origenRegistro ?? '';
  bool hasOrigenRegistro() => _origenRegistro != null;

  void _initializeFields() {
    _nombre = snapshotData['nombre'] as String?;
    _telefono = snapshotData['telefono'] as String?;
    _activo = snapshotData['activo'] as bool?;
    _apellidos = snapshotData['apellidos'] as String?;
    _correo = snapshotData['correo'] as String?;
    _observaciones = snapshotData['observaciones'] as String?;
    _fechaDesactivacion = snapshotData['fechaDesactivacion'] as DateTime?;
    _fechaRegistro = snapshotData['fechaRegistro'] as DateTime?;
    _fechaActualizacion = snapshotData['fechaActualizacion'] as DateTime?;
    _registradoPor = snapshotData['registradoPor'] as DocumentReference?;
    _motivoDesactivacion = snapshotData['motivoDesactivacion'] as String?;
    _codigoPais = snapshotData['codigoPais'] as String?;
    _telefonoNormalizado = snapshotData['telefonoNormalizado'] as String?;
    _origenRegistro = snapshotData['origenRegistro'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('clientas');

  static Stream<ClientasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ClientasRecord.fromSnapshot(s));

  static Future<ClientasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ClientasRecord.fromSnapshot(s));

  static ClientasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ClientasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ClientasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ClientasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ClientasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ClientasRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createClientasRecordData({
  String? nombre,
  String? telefono,
  bool? activo,
  String? apellidos,
  String? correo,
  String? observaciones,
  DateTime? fechaDesactivacion,
  DateTime? fechaRegistro,
  DateTime? fechaActualizacion,
  DocumentReference? registradoPor,
  String? motivoDesactivacion,
  String? codigoPais,
  String? telefonoNormalizado,
  String? origenRegistro,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombre': nombre,
      'telefono': telefono,
      'activo': activo,
      'apellidos': apellidos,
      'correo': correo,
      'observaciones': observaciones,
      'fechaDesactivacion': fechaDesactivacion,
      'fechaRegistro': fechaRegistro,
      'fechaActualizacion': fechaActualizacion,
      'registradoPor': registradoPor,
      'motivoDesactivacion': motivoDesactivacion,
      'codigoPais': codigoPais,
      'telefonoNormalizado': telefonoNormalizado,
      'origenRegistro': origenRegistro,
    }.withoutNulls,
  );

  return firestoreData;
}

class ClientasRecordDocumentEquality implements Equality<ClientasRecord> {
  const ClientasRecordDocumentEquality();

  @override
  bool equals(ClientasRecord? e1, ClientasRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.telefono == e2?.telefono &&
        e1?.activo == e2?.activo &&
        e1?.apellidos == e2?.apellidos &&
        e1?.correo == e2?.correo &&
        e1?.observaciones == e2?.observaciones &&
        e1?.fechaDesactivacion == e2?.fechaDesactivacion &&
        e1?.fechaRegistro == e2?.fechaRegistro &&
        e1?.fechaActualizacion == e2?.fechaActualizacion &&
        e1?.registradoPor == e2?.registradoPor &&
        e1?.motivoDesactivacion == e2?.motivoDesactivacion &&
        e1?.codigoPais == e2?.codigoPais &&
        e1?.telefonoNormalizado == e2?.telefonoNormalizado &&
        e1?.origenRegistro == e2?.origenRegistro;
  }

  @override
  int hash(ClientasRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.telefono,
        e?.activo,
        e?.apellidos,
        e?.correo,
        e?.observaciones,
        e?.fechaDesactivacion,
        e?.fechaRegistro,
        e?.fechaActualizacion,
        e?.registradoPor,
        e?.motivoDesactivacion,
        e?.codigoPais,
        e?.telefonoNormalizado,
        e?.origenRegistro
      ]);

  @override
  bool isValidKey(Object? o) => o is ClientasRecord;
}
