import 'components/project_filter.dart';

import 'package:jaspr/jaspr.dart';

import 'sections/films_heading.dart';
import 'projects_section.dart';
import 'data/projects_data.dart';
import 'sections/films_space.dart';

class FilmsPage extends StatelessComponent {
  const FilmsPage({super.key});
  @override
  Component build(BuildContext context) => Component.fragment([
    filmsHeading(),
    const ProjectFilter(kind: "films"),
    const ProjectsSection(films),
    filmsSpace(),
  ]);
}
