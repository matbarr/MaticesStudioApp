import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ConfiguracionRecord extends FirestoreRecord {
  ConfiguracionRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombreSalon" field.
  String? _nombreSalon;
  String get nombreSalon => _nombreSalon ?? '';
  bool hasNombreSalon() => _nombreSalon != null;

  // "zonaHoraria" field.
  String? _zonaHoraria;
  String get zonaHoraria => _zonaHoraria ?? '';
  bool hasZonaHoraria() => _zonaHoraria != null;

  // "intervaloAgendaMinutos" field.
  int? _intervaloAgendaMinutos;
  int get intervaloAgendaMinutos => _intervaloAgendaMinutos ?? 0;
  bool hasIntervaloAgendaMinutos() => _intervaloAgendaMinutos != null;

  // "minimoCancelacionHoras" field.
  int? _minimoCancelacionHoras;
  int get minimoCancelacionHoras => _minimoCancelacionHoras ?? 0;
  bool hasMinimoCancelacionHoras() => _minimoCancelacionHoras != null;

  // "tasaIVA" field.
  double? _tasaIVA;
  double get tasaIVA => _tasaIVA ?? 0.0;
  bool hasTasaIVA() => _tasaIVA != null;

  // "preciosIncluyenIVA" field.
  bool? _preciosIncluyenIVA;
  bool get preciosIncluyenIVA => _preciosIncluyenIVA ?? false;
  bool hasPreciosIncluyenIVA() => _preciosIncluyenIVA != null;

  // "metodoIVAPredeterminado" field.
  String? _metodoIVAPredeterminado;
  String get metodoIVAPredeterminado => _metodoIVAPredeterminado ?? '';
  bool hasMetodoIVAPredeterminado() => _metodoIVAPredeterminado != null;

  // "permitirIVAManual" field.
  bool? _permitirIVAManual;
  bool get permitirIVAManual => _permitirIVAManual ?? false;
  bool hasPermitirIVAManual() => _permitirIVAManual != null;

  // "reglaRedondeo" field.
  String? _reglaRedondeo;
  String get reglaRedondeo => _reglaRedondeo ?? '';
  bool hasReglaRedondeo() => _reglaRedondeo != null;

  // "recordatorio24h" field.
  bool? _recordatorio24h;
  bool get recordatorio24h => _recordatorio24h ?? false;
  bool hasRecordatorio24h() => _recordatorio24h != null;

  // "recordatorio2h" field.
  bool? _recordatorio2h;
  bool get recordatorio2h => _recordatorio2h ?? false;
  bool hasRecordatorio2h() => _recordatorio2h != null;

  // "proveedorWhatsApp" field.
  String? _proveedorWhatsApp;
  String get proveedorWhatsApp => _proveedorWhatsApp ?? '';
  bool hasProveedorWhatsApp() => _proveedorWhatsApp != null;

  // "enviosAutomaticos" field.
  bool? _enviosAutomaticos;
  bool get enviosAutomaticos => _enviosAutomaticos ?? false;
  bool hasEnviosAutomaticos() => _enviosAutomaticos != null;

  // "fechaActualizacion" field.
  DateTime? _fechaActualizacion;
  DateTime? get fechaActualizacion => _fechaActualizacion;
  bool hasFechaActualizacion() => _fechaActualizacion != null;

  // "TipoConfiguracion" field.
  String? _tipoConfiguracion;
  String get tipoConfiguracion => _tipoConfiguracion ?? '';
  bool hasTipoConfiguracion() => _tipoConfiguracion != null;

  // "minimoInventarioGeneral" field.
  double? _minimoInventarioGeneral;
  double get minimoInventarioGeneral => _minimoInventarioGeneral ?? 0.0;
  bool hasMinimoInventarioGeneral() => _minimoInventarioGeneral != null;

  void _initializeFields() {
    _nombreSalon = snapshotData['nombreSalon'] as String?;
    _zonaHoraria = snapshotData['zonaHoraria'] as String?;
    _intervaloAgendaMinutos =
        castToType<int>(snapshotData['intervaloAgendaMinutos']);
    _minimoCancelacionHoras =
        castToType<int>(snapshotData['minimoCancelacionHoras']);
    _tasaIVA = castToType<double>(snapshotData['tasaIVA']);
    _preciosIncluyenIVA = snapshotData['preciosIncluyenIVA'] as bool?;
    _metodoIVAPredeterminado =
        snapshotData['metodoIVAPredeterminado'] as String?;
    _permitirIVAManual = snapshotData['permitirIVAManual'] as bool?;
    _reglaRedondeo = snapshotData['reglaRedondeo'] as String?;
    _recordatorio24h = snapshotData['recordatorio24h'] as bool?;
    _recordatorio2h = snapshotData['recordatorio2h'] as bool?;
    _proveedorWhatsApp = snapshotData['proveedorWhatsApp'] as String?;
    _enviosAutomaticos = snapshotData['enviosAutomaticos'] as bool?;
    _fechaActualizacion = snapshotData['fechaActualizacion'] as DateTime?;
    _tipoConfiguracion = snapshotData['TipoConfiguracion'] as String?;
    _minimoInventarioGeneral =
        castToType<double>(snapshotData['minimoInventarioGeneral']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('configuracion');

  static Stream<ConfiguracionRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ConfiguracionRecord.fromSnapshot(s));

  static Future<ConfiguracionRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ConfiguracionRecord.fromSnapshot(s));

  static ConfiguracionRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ConfiguracionRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ConfiguracionRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ConfiguracionRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ConfiguracionRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ConfiguracionRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createConfiguracionRecordData({
  String? nombreSalon,
  String? zonaHoraria,
  int? intervaloAgendaMinutos,
  int? minimoCancelacionHoras,
  double? tasaIVA,
  bool? preciosIncluyenIVA,
  String? metodoIVAPredeterminado,
  bool? permitirIVAManual,
  String? reglaRedondeo,
  bool? recordatorio24h,
  bool? recordatorio2h,
  String? proveedorWhatsApp,
  bool? enviosAutomaticos,
  DateTime? fechaActualizacion,
  String? tipoConfiguracion,
  double? minimoInventarioGeneral,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombreSalon': nombreSalon,
      'zonaHoraria': zonaHoraria,
      'intervaloAgendaMinutos': intervaloAgendaMinutos,
      'minimoCancelacionHoras': minimoCancelacionHoras,
      'tasaIVA': tasaIVA,
      'preciosIncluyenIVA': preciosIncluyenIVA,
      'metodoIVAPredeterminado': metodoIVAPredeterminado,
      'permitirIVAManual': permitirIVAManual,
      'reglaRedondeo': reglaRedondeo,
      'recordatorio24h': recordatorio24h,
      'recordatorio2h': recordatorio2h,
      'proveedorWhatsApp': proveedorWhatsApp,
      'enviosAutomaticos': enviosAutomaticos,
      'fechaActualizacion': fechaActualizacion,
      'TipoConfiguracion': tipoConfiguracion,
      'minimoInventarioGeneral': minimoInventarioGeneral,
    }.withoutNulls,
  );

  return firestoreData;
}

class ConfiguracionRecordDocumentEquality
    implements Equality<ConfiguracionRecord> {
  const ConfiguracionRecordDocumentEquality();

  @override
  bool equals(ConfiguracionRecord? e1, ConfiguracionRecord? e2) {
    return e1?.nombreSalon == e2?.nombreSalon &&
        e1?.zonaHoraria == e2?.zonaHoraria &&
        e1?.intervaloAgendaMinutos == e2?.intervaloAgendaMinutos &&
        e1?.minimoCancelacionHoras == e2?.minimoCancelacionHoras &&
        e1?.tasaIVA == e2?.tasaIVA &&
        e1?.preciosIncluyenIVA == e2?.preciosIncluyenIVA &&
        e1?.metodoIVAPredeterminado == e2?.metodoIVAPredeterminado &&
        e1?.permitirIVAManual == e2?.permitirIVAManual &&
        e1?.reglaRedondeo == e2?.reglaRedondeo &&
        e1?.recordatorio24h == e2?.recordatorio24h &&
        e1?.recordatorio2h == e2?.recordatorio2h &&
        e1?.proveedorWhatsApp == e2?.proveedorWhatsApp &&
        e1?.enviosAutomaticos == e2?.enviosAutomaticos &&
        e1?.fechaActualizacion == e2?.fechaActualizacion &&
        e1?.tipoConfiguracion == e2?.tipoConfiguracion &&
        e1?.minimoInventarioGeneral == e2?.minimoInventarioGeneral;
  }

  @override
  int hash(ConfiguracionRecord? e) => const ListEquality().hash([
        e?.nombreSalon,
        e?.zonaHoraria,
        e?.intervaloAgendaMinutos,
        e?.minimoCancelacionHoras,
        e?.tasaIVA,
        e?.preciosIncluyenIVA,
        e?.metodoIVAPredeterminado,
        e?.permitirIVAManual,
        e?.reglaRedondeo,
        e?.recordatorio24h,
        e?.recordatorio2h,
        e?.proveedorWhatsApp,
        e?.enviosAutomaticos,
        e?.fechaActualizacion,
        e?.tipoConfiguracion,
        e?.minimoInventarioGeneral
      ]);

  @override
  bool isValidKey(Object? o) => o is ConfiguracionRecord;
}
