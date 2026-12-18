import 'package:jaspr/jaspr.dart';

import 'sections/film_breadcrumb.dart';
import 'sections/film_title.dart';
import 'sections/film_player.dart';
import 'sections/film_info.dart';
import 'sections/film_story.dart';
import 'sections/film_stills.dart';
import 'sections/film_credits.dart';
import 'sections/film_next.dart';

class FilmPage extends StatelessComponent {
  const FilmPage({super.key});
  @override
  Component build(BuildContext context) => Component.fragment([
    filmBreadcrumb(),
    filmTitle(),
    filmPlayer(),
    filmInfo(),
    filmStory(),
    filmStills(),
    filmCredits(),
    filmNext(),
  ]);
}
