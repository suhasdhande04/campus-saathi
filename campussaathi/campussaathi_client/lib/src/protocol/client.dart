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
import 'dart:async' as _ida;
import 'package:campussaathi_client/src/protocol/overview.dart' as _ib0qyjdt;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// {@category Endpoint}
class EndpointCampus extends _isc.EndpointRef {
  EndpointCampus(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'campus';

  _ida.Future<_ib0qyjdt.Overview> fetch(String visitor) =>
      caller.callServerEndpoint<_ib0qyjdt.Overview>('campus', 'fetch', {
        'visitor': visitor,
      });

  _ida.Future<bool> report(
    String visitor,
    String code,
    String kind,
    double flow,
  ) => caller.callServerEndpoint<bool>('campus', 'report', {
    'visitor': visitor,
    'code': code,
    'kind': kind,
    'flow': flow,
  });

  _ida.Future<bool> confirm(String visitor, int number) =>
      caller.callServerEndpoint<bool>('campus', 'confirm', {
        'visitor': visitor,
        'number': number,
      });

  _ida.Future<bool> resolve(int number) =>
      caller.callServerEndpoint<bool>('campus', 'resolve', {'number': number});
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(_isc.MethodCallContext, Object, StackTrace)? onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointCampus campus = EndpointCampus(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {'campus': campus};

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
