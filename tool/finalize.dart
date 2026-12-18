import 'dart:io';

import 'package:web_portfolio/core/config/site_config.dart';
import 'package:web_portfolio/core/router/app_router.dart';

void main() {
  const root = 'build/jaspr';
  final origin = productionOrigin(Platform.environment['SITE_URL']);
  final routes = Destination.values;
  for (final page in routes) {
    final html = File('$root${page.path}/index.html').readAsStringSync();
    for (final required in [
      '<main',
      '<h1',
      'property="og:title"',
      page.description,
      '/styles/app.css',
      'main.client.dart.js',
      if (origin != null) 'href="$origin${page.path}"',
    ]) {
      if (!html.contains(required)) {
        throw StateError('Missing $required in ${page.path}');
      }
    }
    for (final match in RegExp(r'(?:src|href)="(/[^"#]*)"').allMatches(html)) {
      final path = match[1]!;
      if (!routes.any((r) => r.path == path) &&
          !File('$root$path').existsSync()) {
        throw StateError('Missing $path on ${page.path}');
      }
    }
  }
  // Exclude transitive package test fixtures from the published directory.
  for (final name in ['packages', '.dart_tool']) {
    final directory = Directory('$root/$name');
    if (directory.existsSync()) directory.deleteSync(recursive: true);
  }
  final manifest = File('$root/.build.manifest');
  if (manifest.existsSync()) manifest.deleteSync();
  final base = origin ?? 'http://localhost:8080';
  final sitemap = [
    '<?xml version="1.0" encoding="UTF-8"?>',
    '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">',
    for (final route in routes) '  <url><loc>$base${route.path}</loc></url>',
    '</urlset>',
  ];
  File('$root/sitemap.xml').writeAsStringSync(sitemap.join('\n'));
  if (origin != null) {
    File('$root/robots.txt').writeAsStringSync(
      'Sitemap: $origin/sitemap.xml\n',
      mode: FileMode.append,
    );
  }
  stdout.writeln('Validated ${routes.length} static pages for $base');
}
