/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'confirmation.dart' as _ivtbjdio;
import 'issue_view.dart' as _iqohjq9q;
import 'overview.dart' as _ijhwflsp;
import 'place.dart' as _isaqapjx;
import 'ticket.dart' as _iw5evp47;
export 'confirmation.dart';
export 'issue_view.dart';
export 'overview.dart';
export 'place.dart';
export 'ticket.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ivtbjdio.Confirmation>,
          _is.getType<_iqohjq9q.IssueView>,
          _is.getType<_ijhwflsp.Overview>,
          _is.getType<_isaqapjx.Place>,
          _is.getType<_iw5evp47.Ticket>,
          _is.getType<_ivtbjdio.Confirmation?>,
          _is.getType<_iqohjq9q.IssueView?>,
          _is.getType<_ijhwflsp.Overview?>,
          _is.getType<_isaqapjx.Place?>,
          _is.getType<_iw5evp47.Ticket?>,
          _is.getType<List<_isaqapjx.Place>>,
          _is.getType<List<_iqohjq9q.IssueView>>,
          _is.getType<List<String>>,
        ],
        modules: const [_isp.Protocol.new],
        classNames: const [
          'Confirmation',
          'IssueView',
          'Overview',
          'Place',
          'Ticket',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'saathi_confirmation',
      dartName: 'Confirmation',
      schema: 'public',
      module: 'campussaathi',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'ticketId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'visitor',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'saathi_confirmation_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'ticketId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'visitor',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'saathi_ticket',
      dartName: 'Ticket',
      schema: 'public',
      module: 'campussaathi',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'place',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'flow',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'opened',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'fixed',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'creator',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'openKey',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'saathi_ticket_unique',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'openKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(dynamic data, [Type? t]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ivtbjdio.Confirmation) {
      return _ivtbjdio.Confirmation.fromJson(data) as T;
    }
    if (t == _iqohjq9q.IssueView) {
      return _iqohjq9q.IssueView.fromJson(data) as T;
    }
    if (t == _ijhwflsp.Overview) {
      return _ijhwflsp.Overview.fromJson(data) as T;
    }
    if (t == _isaqapjx.Place) {
      return _isaqapjx.Place.fromJson(data) as T;
    }
    if (t == _iw5evp47.Ticket) {
      return _iw5evp47.Ticket.fromJson(data) as T;
    }
    if (t == _is.getType<_ivtbjdio.Confirmation?>()) {
      return (data != null ? _ivtbjdio.Confirmation.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iqohjq9q.IssueView?>()) {
      return (data != null ? _iqohjq9q.IssueView.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ijhwflsp.Overview?>()) {
      return (data != null ? _ijhwflsp.Overview.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_isaqapjx.Place?>()) {
      return (data != null ? _isaqapjx.Place.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iw5evp47.Ticket?>()) {
      return (data != null ? _iw5evp47.Ticket.fromJson(data) : null) as T;
    }
    if (t == List<_isaqapjx.Place>) {
      return (data as List).map((e) => deserialize<_isaqapjx.Place>(e)).toList()
          as T;
    }
    if (t == List<_iqohjq9q.IssueView>) {
      return (data as List)
              .map((e) => deserialize<_iqohjq9q.IssueView>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ivtbjdio.Confirmation => 'Confirmation',
      _iqohjq9q.IssueView => 'IssueView',
      _ijhwflsp.Overview => 'Overview',
      _isaqapjx.Place => 'Place',
      _iw5evp47.Ticket => 'Ticket',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'campussaathi.',
        '',
      );
    }

    switch (data) {
      case _ivtbjdio.Confirmation():
        return 'Confirmation';
      case _iqohjq9q.IssueView():
        return 'IssueView';
      case _ijhwflsp.Overview():
        return 'Overview';
      case _isaqapjx.Place():
        return 'Place';
      case _iw5evp47.Ticket():
        return 'Ticket';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Confirmation') {
      return deserialize<_ivtbjdio.Confirmation>(data['data']);
    }
    if (dataClassName == 'IssueView') {
      return deserialize<_iqohjq9q.IssueView>(data['data']);
    }
    if (dataClassName == 'Overview') {
      return deserialize<_ijhwflsp.Overview>(data['data']);
    }
    if (dataClassName == 'Place') {
      return deserialize<_isaqapjx.Place>(data['data']);
    }
    if (dataClassName == 'Ticket') {
      return deserialize<_iw5evp47.Ticket>(data['data']);
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ivtbjdio.Confirmation:
        return _ivtbjdio.Confirmation.t;
      case _iw5evp47.Ticket:
        return _iw5evp47.Ticket.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'campussaathi';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _isp.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
