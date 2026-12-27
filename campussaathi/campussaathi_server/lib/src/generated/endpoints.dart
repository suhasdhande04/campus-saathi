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
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/campus_endpoint.dart' as _i70hkba8;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'campus': _i70hkba8.CampusEndpoint()..initialize(server, 'campus', null),
    };
    connectors['campus'] = _is.EndpointConnector(
      name: 'campus',
      endpoint: endpoints['campus']!,
      methodConnectors: {
        'fetch': _is.MethodConnector(
          name: 'fetch',
          params: {
            'visitor': _is.ParameterDescription(
              name: 'visitor',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['campus'] as _i70hkba8.CampusEndpoint).fetch(
                session,
                params['visitor'],
              ),
        ),
        'report': _is.MethodConnector(
          name: 'report',
          params: {
            'visitor': _is.ParameterDescription(
              name: 'visitor',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'kind': _is.ParameterDescription(
              name: 'kind',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'flow': _is.ParameterDescription(
              name: 'flow',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['campus'] as _i70hkba8.CampusEndpoint).report(
                session,
                params['visitor'],
                params['code'],
                params['kind'],
                params['flow'],
              ),
        ),
        'confirm': _is.MethodConnector(
          name: 'confirm',
          params: {
            'visitor': _is.ParameterDescription(
              name: 'visitor',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'number': _is.ParameterDescription(
              name: 'number',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['campus'] as _i70hkba8.CampusEndpoint).confirm(
                session,
                params['visitor'],
                params['number'],
              ),
        ),
        'resolve': _is.MethodConnector(
          name: 'resolve',
          params: {
            'number': _is.ParameterDescription(
              name: 'number',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call: (_is.Session session, Map<String, dynamic> params) async =>
              (endpoints['campus'] as _i70hkba8.CampusEndpoint).resolve(
                session,
                params['number'],
              ),
        ),
      },
    );
  }
}
