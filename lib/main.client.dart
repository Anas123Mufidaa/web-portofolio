import 'features/projects/components/filter_visibility.dart';

import 'package:jaspr/client.dart' hide Element;
import 'package:web/web.dart';

import 'features/projects/components/gallery_viewer.dart';
import 'main.client.options.dart';

void main() {
  Jaspr.initializeApp(options: defaultClientOptions);
  runApp(const ClientApp());
  enableGallery();
  enableFilters();
  document.body!.onKeyDown.listen((event) {
    if (event.key != 'Escape') return;
    final menu = document.querySelector('header details[open]');
    if (menu == null) return;
    menu.removeAttribute('open');
    (menu.querySelector('summary') as HTMLElement).focus();
  });
  document.body!.onClick.listen((event) {
    final target = event.target as Element;
    if (target.closest('header details') == null) {
      document.querySelector('header details[open]')?.removeAttribute('open');
    }
  });
}
