import 'package:jaspr/jaspr.dart';

import 'sections/home_hero.dart';
import 'sections/home_films_heading.dart';
import '../projects/projects_section.dart';
import '../projects/data/projects_data.dart';
import 'sections/home_photo_heading.dart';
import 'sections/home_cards.dart';
import 'sections/home_trusted.dart';
import 'sections/home_about.dart';

class HomePage extends StatelessComponent {
  const HomePage({super.key});
  @override
  Component build(BuildContext context) => Component.fragment([
    homeHero(),
    homeFilmsHeading(),
    const ProjectsSection(films, featured: true),
    homePhotoHeading(),
    homeCards(),
    homeTrusted(),
    homeAbout(),
  ]);
}
