import 'dart:io';

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import 'app.dart';
import 'core/config/site_config.dart';
import 'core/router/app_router.dart';
import 'main.server.options.dart';

void main() {
  Jaspr.initializeApp(options: defaultServerOptions);
  runApp(
    const Document(
      lang: 'en',
      title: siteName,
      head: [
        link(rel: 'icon', href: '/assets/icons/play.png'),
        link(
          rel: 'preload',
          href: '/assets/fonts/outfit.woff2',
          attributes: {
            'as': 'font',
            'type': 'font/woff2',
            'crossorigin': 'anonymous',
          },
        ),
        link(rel: 'stylesheet', href: '/styles/app.css'),
      ],
      body: _Site(),
    ),
  );
}

class _Site extends StatelessComponent {
  const _Site();
  @override
  Component build(BuildContext context) {
    final path = Uri.parse(context.url).path;
    final page = Destination.values.firstWhere(
      (item) => path == item.path || path == '${item.path}/',
      orElse: () => Destination.home,
    );
    final origin = productionOrigin(Platform.environment['SITE_URL']);
    final metadata = {
      'og:type': 'website',
      'og:site_name': siteName,
      'og:title': page.title,
      'og:description': page.description,
      'og:image': '${origin ?? ''}/assets/images/${page.cover}.webp',
      if (origin != null) 'og:url': '$origin${page.path}',
    };
    return Component.fragment([
      Document.head(
        meta: {'description': page.description},
        children: [
          for (final tag in metadata.entries)
            meta(attributes: {'property': tag.key}, content: tag.value),
          if (origin != null)
            link(rel: 'canonical', href: '$origin${page.path}'),
        ],
      ),
      const App(),
    ]);
  }
}
