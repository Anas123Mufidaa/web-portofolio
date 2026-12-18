import 'dart:convert';
import 'dart:io';

import 'package:web_portfolio/core/router/app_router.dart';

/// Package only the verified static build. This does not contact Vercel.
void main() {
  final source = Directory('build/jaspr');
  final output = Directory('build/vercel-output');
  if (output.existsSync()) output.deleteSync(recursive: true);
  for (final file in source.listSync(recursive: true).whereType<File>()) {
    final relative = file.path.substring(source.path.length + 1);
    if (relative.split('/').any((part) => part.startsWith('.'))) continue;
    final dest = File('${output.path}/static/$relative');
    dest.parent.createSync(recursive: true);
    file.copySync(dest.path);
  }
  final config = {
    'version': 3,
    'routes': [
      {
        'src': r'/assets/(.*)',
        'headers': {
          'Cache-Control':
              'public, max-age=86400, stale-while-revalidate=604800',
        },
        'continue': true,
      },
      for (final page in Destination.values.where((page) => page.path != '/'))
        {
          'src': '^${page.path}/\$',
          'status': 308,
          'headers': {'Location': page.path},
        },
      for (final page in Destination.values)
        {
          'src': '^${page.path}\$',
          'dest': page.path == '/' ? '/index.html' : '${page.path}/index.html',
        },
      {'handle': 'filesystem'},
    ],
  };
  File('${output.path}/config.json')
      .writeAsStringSync(const JsonEncoder.withIndent('  ').convert(config));
}
