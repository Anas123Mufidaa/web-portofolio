import 'dart:convert';

import 'package:jaspr/server.dart';
import 'package:test/test.dart';
import 'package:web_portfolio/core/router/app_router.dart';
import 'package:web_portfolio/features/projects/data/projects_data.dart';
import 'package:web_portfolio/features/projects/components/project_card.dart';

void main() {
  Jaspr.initializeApp(
    options: const ServerOptions(clientId: "main.client.dart.js"),
  );
  test('paths and titles are unique and all detail targets resolve', () {
    final paths = Destination.values.map((r) => r.path).toSet();
    expect(paths, hasLength(9));
    expect(
      Destination.values.map((r) => r.title).toSet(),
      hasLength(paths.length),
    );
    for (final project in [...films, ...bands, ...events]) {
      if (project.path case final path?) expect(paths, contains(path));
    }
  });
  test('filter supports combined categories and event years', () {
    expect(bands.first.matches('TOUR'), isTrue);
    expect(bands.first.matches('CONCERT'), isTrue);
    expect(events.first.matches('2024'), isFalse);
    expect(events.first.matches('2025'), isTrue);
    expect(films.where((p) => p.matches('ALL')), hasLength(6));
  });
  test(
    'server-rendered cards use real links only for available details',
    () async {
      final linked = await renderComponent(
        ProjectCard(films.first, events: false),
        standalone: true,
      );
      expect(utf8.decode(linked.body), contains('href="/film/nada-senja"'));
      final pending = await renderComponent(
        ProjectCard(films[1], events: false),
        standalone: true,
      );
      expect(utf8.decode(pending.body), isNot(contains('href=')));
      expect(utf8.decode(pending.body), contains('disabled'));
    },
  );
}
