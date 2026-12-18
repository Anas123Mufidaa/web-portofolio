import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import 'models/project.dart';
import 'components/project_filter.dart';
import 'components/project_card.dart';

class ProjectsSection extends StatelessComponent {
  const ProjectsSection(
    this.projects, {
    this.featured = false,
    this.isEvent = false,
    super.key,
  });
  final List<Project> projects;
  final bool featured, isEvent;
  @override
  Component build(BuildContext context) =>
      section(classes: 'grid gap-3 wide:gap-10', [
        for (final (i, project)
            in projects.take(featured ? 3 : projects.length).indexed)
          div(
            classes: !project.isFilm && i == 4 ? 'hidden wide:block' : null,
            attributes: {
              'data-project': '$i',
              'data-matches': filters.values
                  .expand((group) => group)
                  .toSet()
                  .where(project.matches)
                  .join('|'),
            },
            [ProjectCard(project, events: isEvent)],
          ),
      ]);
}
