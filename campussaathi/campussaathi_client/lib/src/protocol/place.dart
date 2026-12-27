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

abstract class Place
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Place._({
    required this.code,
    required this.facility,
    required this.building,
    required this.floor,
    required this.direction,
    required this.problems,
  });

  factory Place({
    required String code,
    required String facility,
    required String building,
    required String floor,
    required String direction,
    required List<String> problems,
  }) = _PlaceImpl;

  factory Place.fromJson(Map<String, dynamic> jsonSerialization) {
    return Place(
      code: jsonSerialization['code'] as String,
      facility: jsonSerialization['facility'] as String,
      building: jsonSerialization['building'] as String,
      floor: jsonSerialization['floor'] as String,
      direction: jsonSerialization['direction'] as String,
      problems: _icqs3mnk.Protocol().deserialize<List<String>>(
        jsonSerialization['problems'],
      ),
    );
  }

  String code;

  String facility;

  String building;

  String floor;

  String direction;

  List<String> problems;

  /// Returns a shallow copy of this [Place]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Place copyWith({
    String? code,
    String? facility,
    String? building,
    String? floor,
    String? direction,
    List<String>? problems,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Place',
      'code': code,
      'facility': facility,
      'building': building,
      'floor': floor,
      'direction': direction,
      'problems': problems.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Place',
      'code': code,
      'facility': facility,
      'building': building,
      'floor': floor,
      'direction': direction,
      'problems': problems.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PlaceImpl extends Place {
  _PlaceImpl({
    required String code,
    required String facility,
    required String building,
    required String floor,
    required String direction,
    required List<String> problems,
  }) : super._(
         code: code,
         facility: facility,
         building: building,
         floor: floor,
         direction: direction,
         problems: problems,
       );

  /// Returns a shallow copy of this [Place]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Place copyWith({
    String? code,
    String? facility,
    String? building,
    String? floor,
    String? direction,
    List<String>? problems,
  }) {
    return Place(
      code: code ?? this.code,
      facility: facility ?? this.facility,
      building: building ?? this.building,
      floor: floor ?? this.floor,
      direction: direction ?? this.direction,
      problems: problems ?? this.problems.map((e0) => e0).toList(),
    );
  }
}
