import 'package:jaspr/jaspr.dart';

import 'core/router/app_router.dart';
import 'shared/layouts/base_layout.dart';
import 'features/home/home_page.dart';
import 'features/projects/films_page.dart';
import 'features/projects/film_page.dart';
import 'features/projects/bands_page.dart';
import 'features/projects/events_page.dart';
import 'features/projects/band_page.dart';
import 'features/projects/event_page.dart';
import 'features/about/about_page.dart';
import 'features/contact/contact_page.dart';

class App extends StatelessComponent {
  const App({super.key});
  @override
  Component build(BuildContext context) => appRouter(
    (route) => BaseLayout(switch (route) {
      Destination.home => const HomePage(),
      Destination.films => const FilmsPage(),
      Destination.film => const FilmPage(),
      Destination.bands => const BandsPage(),
      Destination.events => const EventsPage(),
      Destination.band => const BandPage(),
      Destination.event => const EventPage(),
      Destination.about => const AboutPage(),
      Destination.contact => const ContactPage(),
    }, contact: route == Destination.contact),
  );
}
