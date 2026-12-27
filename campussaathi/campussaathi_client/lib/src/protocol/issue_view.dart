/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class IssueView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  IssueView._({
    required this.number,
    required this.place,
    required this.kind,
    required this.flow,
    required this.opened,
    this.fixed,
    required this.votes,
    required this.participated,
    required this.high,
  });

  factory IssueView({
    required int number,
    required String place,
    required String kind,
    required double flow,
    required DateTime opened,
    DateTime? fixed,
    required int votes,
    required bool participated,
    required bool high,
  }) = _IssueViewImpl;

  factory IssueView.fromJson(Map<String, dynamic> jsonSerialization) {
    return IssueView(
      number: jsonSerialization['number'] as int,
      place: jsonSerialization['place'] as String,
      kind: jsonSerialization['kind'] as String,
      flow: (jsonSerialization['flow'] as num).toDouble(),
      opened: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['opened']),
      fixed: jsonSerialization['fixed'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['fixed']),
      votes: jsonSerialization['votes'] as int,
      participated: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['participated'],
      ),
      high: _isc.BoolJsonExtension.fromJson(jsonSerialization['high']),
    );
  }

  int number;

  String place;

  String kind;

  double flow;

  DateTime opened;

  DateTime? fixed;

  int votes;

  bool participated;

  bool high;

  /// Returns a shallow copy of this [IssueView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  IssueView copyWith({
    int? number,
    String? place,
    String? kind,
    double? flow,
    DateTime? opened,
    DateTime? fixed = const _isc.$UndefinedDateTime(),
    int? votes,
    bool? participated,
    bool? high,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'IssueView',
      'number': number,
      'place': place,
      'kind': kind,
      'flow': flow,
      'opened': opened.toJson(),
      if (fixed != null) 'fixed': fixed?.toJson(),
      'votes': votes,
      'participated': participated,
      'high': high,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'IssueView',
      'number': number,
      'place': place,
      'kind': kind,
      'flow': flow,
      'opened': opened.toJson(),
      if (fixed != null) 'fixed': fixed?.toJson(),
      'votes': votes,
      'participated': participated,
      'high': high,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _IssueViewImpl extends IssueView {
  _IssueViewImpl({
    required int number,
    required String place,
    required String kind,
    required double flow,
    required DateTime opened,
    DateTime? fixed,
    required int votes,
    required bool participated,
    required bool high,
  }) : super._(
         number: number,
         place: place,
         kind: kind,
         flow: flow,
         opened: opened,
         fixed: fixed,
         votes: votes,
         participated: participated,
         high: high,
       );

  /// Returns a shallow copy of this [IssueView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  IssueView copyWith({
    int? number,
    String? place,
    String? kind,
    double? flow,
    DateTime? opened,
    DateTime? fixed = const _isc.$UndefinedDateTime(),
    int? votes,
    bool? participated,
    bool? high,
  }) {
    return IssueView(
      number: number ?? this.number,
      place: place ?? this.place,
      kind: kind ?? this.kind,
      flow: flow ?? this.flow,
      opened: opened ?? this.opened,
      fixed: fixed is _isc.UndefinedSentinel ? this.fixed : fixed,
      votes: votes ?? this.votes,
      participated: participated ?? this.participated,
      high: high ?? this.high,
    );
  }
}
