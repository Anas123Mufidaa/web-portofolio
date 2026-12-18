import 'package:web/web.dart';

/// Cards stay server-rendered when only the filter controls hydrate.
void enableFilters() {
  final controls = document.querySelector('.filters');
  if (controls == null) return;
  controls.onClick.listen((event) {
    final filter = (event.target as Element)
        .closest('button')
        ?.getAttribute('data-filter');
    if (filter == null) return;
    final cards = document.querySelectorAll('[data-project]');
    for (var i = 0; i < cards.length; i++) {
      final card = cards.item(i) as HTMLElement;
      card.toggleAttribute(
        "hidden",
        !(card.getAttribute('data-matches') ?? '').split('|').contains(filter),
      );
    }
  });
}
