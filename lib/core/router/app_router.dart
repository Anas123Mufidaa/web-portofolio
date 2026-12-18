import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../config/site_config.dart';

enum Destination {
  home('/', 'Filmmaker & Photographer'),
  films('/film', 'Film & Video'),
  film('/film/nada-senja', 'Nada Senja Festival 2025 — Official Aftermovie'),
  bands('/band', 'Band Photography'),
  band('/band/arunika', 'Arunika — Pulang Tour 2025'),
  events('/event', 'Event Photography'),
  event('/event/nada-senja', 'Nada Senja Festival 2025'),
  about('/about', 'About'),
  contact('/contact', 'Contact');

  const Destination(this.path, this.label);
  final String path;
  final String label;
  String get title => '$label | $siteName';
}

Router appRouter(Component Function(Destination) page) => Router(
  routes: [
    for (final destination in Destination.values)
      Route(
        path: destination.path,
        title: destination.title,
        builder: (_, _) => page(destination),
      ),
  ],
);

extension PageMetadata on Destination {
  String get description => switch (this) {
    Destination.home => siteDescription,
    Destination.about => 'Meet Faris Anugrah, a Yogyakarta filmmaker and photographer. Explore his services, journey and gear.',
    Destination.contact => 'Contact Faris Anugrah about film production, band photography or event coverage in Indonesia.',
    Destination.films => 'Watch the work of Faris Anugrah across music videos, short films, documentaries and festival aftermovies.',
    Destination.film => 'The story, stills and credits behind the Nada Senja Festival 2025 official aftermovie.',
    Destination.bands => 'Concert, tour and press photography for Arunika, The Senandika and other Indonesian bands.',
    Destination.band => 'A selection of photographs from Arunika’s Pulang tour across eight cities in Java.',
    Destination.events => 'Photography from Indonesian festivals, charity concerts, exhibitions and live events.',
    Destination.event => 'Stage and crowd photography from three days of Nada Senja Festival 2025 in Yogyakarta.',
  };
  String get cover => switch (this) {
    Destination.home => 'projector',
    Destination.films || Destination.film => 'sunset_stage',
    Destination.bands || Destination.band => 'drummer',
    Destination.events || Destination.event => 'festival_audience',
    Destination.contact || Destination.about => 'portrait',
  };
}
