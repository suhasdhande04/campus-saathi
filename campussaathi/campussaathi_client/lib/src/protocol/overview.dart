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
import 'package:campussaathi_client/src/protocol/protocol.dart' as _icqs3mnk;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'issue_view.dart' as _iqohjq9q;
import 'place.dart' as _isaqapjx;

abstract class Overview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Overview._({
    required this.places,
    required this.issues,
    required this.serverTime,
  });

  factory Overview({
    required List<_isaqapjx.Place> places,
    required List<_iqohjq9q.IssueView> issues,
    required DateTime serverTime,
  }) = _OverviewImpl;

  factory Overview.fromJson(Map<String, dynamic> jsonSerialization) {
    return Overview(
      places: _icqs3mnk.Protocol().deserialize<List<_isaqapjx.Place>>(
        jsonSerialization['places'],
      ),
      issues: _icqs3mnk.Protocol().deserialize<List<_iqohjq9q.IssueView>>(
        jsonSerialization['issues'],
      ),
      serverTime: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['serverTime'],
      ),
    );
  }

  List<_isaqapjx.Place> places;

  List<_iqohjq9q.IssueView> issues;

  DateTime serverTime;

  /// Returns a shallow copy of this [Overview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Overview copyWith({
    List<_isaqapjx.Place>? places,
    List<_iqohjq9q.IssueView>? issues,
    DateTime? serverTime,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Overview',
      'places': places.toJson(valueToJson: (v) => v.toJson()),
      'issues': issues.toJson(valueToJson: (v) => v.toJson()),
      'serverTime': serverTime.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Overview',
      'places': places.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'issues': issues.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'serverTime': serverTime.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _OverviewImpl extends Overview {
  _OverviewImpl({
    required List<_isaqapjx.Place> places,
    required List<_iqohjq9q.IssueView> issues,
    required DateTime serverTime,
  }) : super._(places: places, issues: issues, serverTime: serverTime);

  /// Returns a shallow copy of this [Overview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Overview copyWith({
    List<_isaqapjx.Place>? places,
    List<_iqohjq9q.IssueView>? issues,
    DateTime? serverTime,
  }) {
    return Overview(
      places: places ?? this.places.map((e0) => e0.copyWith()).toList(),
      issues: issues ?? this.issues.map((e0) => e0.copyWith()).toList(),
      serverTime: serverTime ?? this.serverTime,
    );
  }
}
