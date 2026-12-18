import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

Component photo(
  String name, {
  String alt = '',
  String classes = 'absolute inset-0 size-full object-cover -z-20',
  bool priority = false,
  bool smallOnly = false,
  String? sizes,
}) {
  final path = '/assets/images/$name';
  return img(
    src: '${path}_sm.webp',
    alt: alt,
    classes: classes,
    attributes: {
      if (!smallOnly)
        'srcset':
            '${path}_sm.webp 750w, $path.webp ${name == "portrait" ? 1200 : 1600}w',
      if (!smallOnly)
        'sizes':
            sizes ??
            (name == 'portrait' ? '(min-width: 1024px) 560px, 100vw' : '100vw'),
      if (priority) 'fetchpriority': 'high' else 'loading': 'lazy',
      'decoding': 'async',
    },
  );
}
