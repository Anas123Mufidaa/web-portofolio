// dart format off
// ignore_for_file: type=lint

// GENERATED FILE, DO NOT MODIFY
// Generated with jaspr_builder

import 'package:jaspr/server.dart';
import 'package:web_portfolio/features/projects/components/project_filter.dart'
    as _project_filter;

/// Default [ServerOptions] for use with your Jaspr project.
///
/// Use this to initialize Jaspr **before** calling [runApp].
///
/// Example:
/// ```dart
/// import 'main.server.options.dart';
///
/// void main() {
///   Jaspr.initializeApp(
///     options: defaultServerOptions,
///   );
///
///   runApp(...);
/// }
/// ```
ServerOptions get defaultServerOptions => ServerOptions(
  clientId: 'main.client.dart.js',
  clients: {
    _project_filter.ProjectFilter: ClientTarget<_project_filter.ProjectFilter>(
      'project_filter',
      params: __project_filterProjectFilter,
    ),
  },
);

Map<String, Object?> __project_filterProjectFilter(
  _project_filter.ProjectFilter c,
) => {'kind': c.kind};
